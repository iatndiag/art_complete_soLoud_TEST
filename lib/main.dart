
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'audio/audio_isolate.dart';
import 'constants/const_nd_vars.dart';
// 1. Define global notifier for logs
final ValueNotifier<String> logNotifier = ValueNotifier<String>("");
// 2. Helper function to update UI logs
void appendToUiLog(String message) {
  final timestamp = DateTime.now().toString().split(' ').last.substring(0, 8);
  logNotifier.value = "$timestamp: $message\n${logNotifier.value}";
}
Isolate? _playerIsolate;
SendPort? _sendPortToPlayer;
ReceivePort? _receivePort;
Stream? _playerStream;
Map<String, String> cachedFilesPaths = {};
Future<void> unpackAssetsToTemp() async {
  final dir = await getTemporaryDirectory();
  final sub = ['sprites'];
  for (var typ in sub) {
    final tdr = Directory(
        '${dir.path}/assets/$typ'.replaceAll(RegExp(r'[/\\]+'), '/'));
    if (!await tdr.exists()) {
      await tdr.create(recursive: true);
    }
  }
  final spriteFile = 'assets/sprites/sprite.wav';
  final spriteDest = File('${dir.path}/$spriteFile'.replaceAll(
      RegExp(r'[/\\]+'), Platform.isWindows ? r'\' : '/'));
  if (!await spriteDest.exists()) {
    try {
      if (!await spriteDest.parent.exists()) await spriteDest.parent.create(
          recursive: true);
      final bts = await rootBundle.load(spriteFile);
      final raf = await spriteDest.open(mode: FileMode.write);
      await raf.writeFrom(bts.buffer.asUint8List());
      await raf.flush();
      await raf.close();
      cachedFilesPaths[spriteFile] = spriteDest.path;
    } catch (e) {}
  } else {
    cachedFilesPaths[spriteFile] = spriteDest.path;
  }
}
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Music App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Music App Home Page'),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  Future<void> initIsolateFunctions() async {
    if (_playerIsolate != null) {
      developer.log('Isolate already initialized', name: 'PlayerIsolate');
      return;
    }
    try {
      await unpackAssetsToTemp();
      _receivePort = ReceivePort();
      _playerStream = _receivePort!.asBroadcastStream();
      developer.log('Spawning player isolate...', name: 'PlayerIsolate');
      _playerIsolate = await Isolate.spawn(playerIsolateEntryPoint, _receivePort!.sendPort);
      _playerStream!.listen((message) {
        if (message is SendPort) {
          _sendPortToPlayer = message;
          developer.log('Received SendPort from Isolate', name: 'PlayerIsolate');
          _sendPortToPlayer!.send(RootIsolateToken.instance!);
        } else if (message is (String, dynamic)) {
          final (String event, dynamic payload) = message;
          developer.log('Event received: $event | Payload: $payload', name: 'PlayerIsolate');
          switch (event) {
            case 'STATUS':
              if (payload == "TOKEN_READY") {
                developer.log('Token ready, sending cached file paths', name: 'PlayerIsolate');
                _sendPortToPlayer?.send(cachedFilesPaths);
              }
              break;
            case 'LOG':
                appendToUiLog('Isolate: $payload');
              break;
          }
        }
      });
    } catch (e, stackTrace) {
      developer.log('Error initializing isolate', name: 'PlayerIsolate', error: e, stackTrace: stackTrace);
    }
  }
@override
void initState() {
  super.initState();
  initIsolateFunctions();
}
  void _sendDataNdCommand(int iStarts, int iEnds, List jBtnRelease, List csvLst, int notesByBit, bool rngExtend) {
    developer.log('Preparing to send data to player isolate', name: 'SendData');
    List<dynamic> allData = [
      nt$.value,
      iStarts,
      iEnds,
      jBtnRelease is List ? jBtnRelease : [],
      csvLst is List ? csvLst : [],
      notesByBit,
      rngExtend,
    ];
    if (_sendPortToPlayer != null && allData.isNotEmpty) {
      developer.log('Sending PLAY_DATA event with ${allData.length} parameters', name: 'SendData');
      _sendPortToPlayer!.send(('PLAY_DATA', allData));
    } else {
      developer.log('Failed to send: _sendPortToPlayer is null or data is empty', name: 'SendData', level: 900);
    }
  }
  @override
  Widget build(BuildContext context) {
    developer.log('Building UI tree', name: 'UI_Event');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: <Widget>[
          const SizedBox(height: 20),
          const Center(
            child: Text('Press button to send data and command to Isolate:'),
          ),
          const Divider(),
          const Text('Console Logs:', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ValueListenableBuilder<String>(
                valueListenable: logNotifier,
                builder: (context, logText, child) {
                  return SingleChildScrollView(
                    child: Text(
                      logText,
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 11,
                        fontFamily: 'monospace',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          developer.log('FloatingActionButton pressed: triggering _sendDataNdCommand', name: 'UI_Event');
          _sendDataNdCommand(0, 36, [], ISOcsvLst, 21, false);
        },
        tooltip: 'Play',
        child: const Icon(Icons.play_circle_outline),
      ),
    );
  }
}
