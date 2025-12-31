import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'dart:isolate';
import 'dart:ui';
import 'package:flutter/services.dart';
import '../constants/const_nd_vars.dart';
@pragma('vm:entry-point')
SoLoud audioEngine = SoLoud.instance;
Map<String, AudioSource> soundCache = {};
late SendPort portToMain;
int maxVoices = 64;
List<SoundHandle> _activeHandles = List.filled(maxVoices, const SoundHandle(0));
List<AudioSource?> _sourceSlots = List.filled(maxVoices, null);
List<String> _slotFilePaths = List.filled(maxVoices, "");
AudioSource? _kSpriteSource;
void playerIsolateEntryPoint(SendPort sendPortToMain) async {
  developer.log('Isolate entry point started', name: 'PlayerIsolate');
  portToMain = sendPortToMain;
  portToMain.send(('LOG', 'Isolate entry point started'));
  final receivePortFromMain = ReceivePort();
  sendPortToMain.send(receivePortFromMain.sendPort);
  receivePortFromMain.listen((message) async {
    developer.log('Isolate received message: ${message.runtimeType}', name: 'PlayerIsolate');
    portToMain.send(('LOG', 'Isolate received message: ${message.runtimeType}'));
    if (message is Map) {
      developer.log('Processing cached file paths', name: 'PlayerIsolate');
      portToMain.send(('LOG', 'Processing cached file paths'));
      cachedFilesPaths = message.map((key, value) => MapEntry(key.toString(), value.toString()));
      await preCacheAll();
    }
    if (message is RootIsolateToken) {
      developer.log('Initializing BackgroundIsolateBinaryMessenger with token', name: 'PlayerIsolate');
      portToMain.send(('LOG', 'Initializing BackgroundIsolateBinaryMessenger with token'));
      BackgroundIsolateBinaryMessenger.ensureInitialized(message);
      try {
        if (!audioEngine.isInitialized) {
          await audioEngine.init();
          audioEngine.setGlobalVolume(1.0);
          developer.log('Audio engine initialized, sending TOKEN_READY', name: 'PlayerIsolate');
          portToMain.send(('LOG', 'Audio engine initialized, sending TOKEN_READY'));
          portToMain.send(('STATUS', "TOKEN_READY"));
        }
      } catch (e, stack) {
        developer.log('Audio engine init error', name: 'PlayerIsolate', error: e, stackTrace: stack);
        portToMain.send(('LOG', 'Audio engine init error: $e'));
      }
    }
    if (message is (String, dynamic)) {
      final (String event, dynamic payload) = message;
      developer.log('Received event: $event', name: 'PlayerIsolate');
      portToMain.send(('LOG', 'Received event: $event'));
      switch (event) {
        case 'PLAY_DATA':
          developer.log('Processing PLAY_DATA', name: 'PlayerIsolate');
          portToMain.send(('LOG', 'Processing PLAY_DATA'));
          if (payload is List && payload.length >= 7) {
            try {
              final NtState ntState = payload[0] as NtState;
              ISOiStarts = payload[1];
              ISOiEnds = payload[2];
              ISOjBtnRelease = payload[3];
              ISOcsvLst = payload[4];
              ISOnotesByBit = payload[5];
              ISOrngExtend = payload[6];
              developer.log('Executing ISOlistTraversal', name: 'PlayerIsolate');
              portToMain.send(('LOG', 'Executing ISOlistTraversal'));
              await ISOlistTraversal(ntState);
            } catch (e, stack) {
              developer.log('Error during PLAY_DATA traversal', name: 'PlayerIsolate', error: e, stackTrace: stack);
              portToMain.send(('LOG', 'Error during PLAY_DATA traversal: $e'));
            }
          } else {
            developer.log('Invalid PLAY_DATA payload length', name: 'PlayerIsolate', level: 900);
            portToMain.send(('LOG', 'Invalid PLAY_DATA payload length'));
          }
          break;
      }
    }
  });
}
Map<String, SoundHandle> persistentHandles = {};
Future<void> preCacheAll() async {
  developer.log('Starting preCacheAll process', name: 'PlayerIsolate');
  portToMain.send(('LOG', 'Starting preCacheAll process'));
  String spritePath = 'assets/sprites/sprite.wav';
  if (cachedFilesPaths.containsKey(spritePath)) {
    try {
      developer.log('Loading file into memory: $spritePath', name: 'PlayerIsolate');
      portToMain.send(('LOG', 'Loading file into memory: $spritePath'));
      _kSpriteSource = await audioEngine.loadFile(cachedFilesPaths[spritePath]!, mode: LoadMode.memory);
      if (_kSpriteSource != null) {
        int count = 0;
        developer.log('Sprite source loaded, initializing handles...', name: 'PlayerIsolate');
        portToMain.send(('LOG', 'Sprite source loaded, initializing handles...'));
        for (String key in kSpriteData.keys) {
          if (count >= 50) break;
          final handle = await audioEngine.play(_kSpriteSource!, volume: 0.0, paused: true);
          audioEngine.setProtectVoice(handle, true);
          final segment = kSpriteData[key]!;
          audioEngine.seek(handle, Duration(milliseconds: (segment.start * 1000).toInt()));
          persistentHandles[key] = handle;
          count++;
        }
        developer.log('Pre-caching complete. Handles created: $count', name: 'PlayerIsolate');
        portToMain.send(('LOG', 'Pre-caching complete. Handles created: $count'));
      }
    } catch (e, stack) {
      developer.log('Error during pre-caching', name: 'PlayerIsolate', error: e, stackTrace: stack);
      portToMain.send(('LOG', 'Error during pre-caching: $e'));
    }
  } else {
    developer.log('Sprite path not found in cachedFilesPaths', name: 'PlayerIsolate', level: 900);
    portToMain.send(('LOG', 'Sprite path not found in cachedFilesPaths'));
  }
  developer.log('Sending STATUS: DATA_READY to main', name: 'PlayerIsolate');
  portToMain.send(('LOG', 'Sending STATUS: DATA_READY to main'));
  portToMain.send(('STATUS', "DATA_READY"));
}
playSound(int tuning, int number, int shortOrLong, double vol, int ext) async {
  developer.log('playSound called: tuning=$tuning, number=$number, shortOrLong=$shortOrLong, vol=$vol', name: 'AudioEngine');
  portToMain.send(('LOG', 'playSound call: tuning=$tuning, number=$number, shortOrLong=$shortOrLong'));
  if (!audioEngine.isInitialized) {
    developer.log('Audio engine not initialized, initializing now...', name: 'AudioEngine');
    portToMain.send(('LOG', 'Audio engine not initialized, initializing now...'));
    await audioEngine.init();
    audioEngine.setGlobalVolume(1.0);
  }
  if (_kSpriteSource == null) {
    String spriteAssetPath = 'assets/sprites/sprite.wav';
    String? localPath = cachedFilesPaths[spriteAssetPath];
    developer.log('Sprite source is null, attempting to load from: $localPath', name: 'AudioEngine');
    portToMain.send(('LOG', 'Sprite source is null, loading from: $localPath'));
    if (localPath != null && File(localPath).existsSync()) {
      _kSpriteSource = await audioEngine.loadFile(localPath, mode: LoadMode.memory);
    } else {
      developer.log('Failed to load sprite source: localPath is null or file does not exist', name: 'AudioEngine', level: 900);
      portToMain.send(('LOG', 'CRITICAL: Failed to load sprite source file!'));
      return;
    }
  }
  int tIdx = tuning - 1;
  if (tIdx > 10) tIdx = 10;
  int nIdx = number - 1;
  int sOl = shortOrLong - 1;
  if (tIdx < 0 || tIdx >= krSnd.length) {
    developer.log('Invalid tuning index: $tIdx', name: 'AudioEngine', level: 900);
    portToMain.send(('LOG', 'Invalid tuning index: $tIdx'));
    return;
  }
  List tuningList = krSnd[tIdx];
  if (nIdx < 0 || nIdx >= tuningList.length) {
    developer.log('Invalid number index: $nIdx', name: 'AudioEngine', level: 900);
    portToMain.send(('LOG', 'Invalid number index: $nIdx'));
    return;
  }
  List noteVariants = tuningList[nIdx];
  if (sOl < 0 || sOl >= noteVariants.length) {
    developer.log('Invalid shortOrLong index: $sOl', name: 'AudioEngine', level: 900);
    portToMain.send(('LOG', 'Invalid shortOrLong index: $sOl'));
    return;
  }
  String nam = noteVariants[sOl].toString().replaceAll(RegExp(r'[\r\n\t]'), '').trim();
  SpriteSegment? segment = kSpriteData[nam];
  if (segment == null && nam.length > 4) {
    segment = kSpriteData[nam.substring(0, 4)];
  }
  if (segment != null && _kSpriteSource != null) {
    int slotIdx = (tIdx * 22 + nIdx) % maxVoices;
    if (_activeHandles[slotIdx] != const SoundHandle(0)) {
      portToMain.send(('LOG', 'Stopping active handle in slot $slotIdx before reuse'));
      audioEngine.stop(_activeHandles[slotIdx]);
    }
    try {
      final newHandle = await audioEngine.play(
        _kSpriteSource!,
        volume: vol,
        paused: true,
      );
      final Duration startPos = Duration(milliseconds: (segment.start * 1000).toInt());
      final Duration duration = Duration(milliseconds: (segment.duration * 1000).toInt());
      final int currentRss = ProcessInfo.currentRss;
      final double memoryMb = currentRss / 1024 / 1024;
      portToMain.send(('LOG', 'SPRITE: "$nam" | START: ${startPos.inMilliseconds}ms | DUR: ${duration.inMilliseconds}ms | HANDLE: ${newHandle.id}'));
      portToMain.send(('LOG', 'Memory Consumption: ${memoryMb.toStringAsFixed(2)} MB ($currentRss bytes)'));
      audioEngine.seek(newHandle, startPos);
      audioEngine.scheduleStop(newHandle, startPos + duration);
      audioEngine.setPause(newHandle, false);
      _activeHandles[slotIdx] = newHandle;
      developer.log('Note: $nam | Slot: $slotIdx | RAM: ${memoryMb.toStringAsFixed(2)} MB', name: 'AudioEngine');
    } catch (e, stack) {
      developer.log('Error in playSound execution', name: 'AudioEngine', error: e, stackTrace: stack);
      portToMain.send(('LOG', 'Error in playSound play/seek: $e'));
    }
  } else {
    developer.log('Segment not found for name: $nam', name: 'AudioEngine', level: 900);
    portToMain.send(('LOG', 'SPRITE ERROR: Segment "$nam" NOT FOUND in kSpriteData or _kSpriteSource is null'));
  }
} // end playSound()
bool _isTraversing = false;
Future<void> ISOlistTraversal(NtState ntState) async {
  if (_isTraversing) {
    developer.log('Traversal already in progress, skipping', name: 'Traversal');
    portToMain.send(('LOG', 'Traversal already in progress, skipping'));
    return;
  }
  _isTraversing = true;
  developer.log('Starting ISOlistTraversal: starts=$ISOiStarts, ends=$ISOiEnds', name: 'Traversal');
  portToMain.send(('LOG', 'Starting ISOlistTraversal: starts=$ISOiStarts, ends=$ISOiEnds'));
  List<int> jBtnRelease = [];
  portToMain.send(('STATUS', 'running'));
  var PBIT = ntState.playingBit;
  if (ISOiEnds > ISOcsvLst.length) ISOiEnds = ISOcsvLst.length;
  final int currentSpeed = 100;
  for (int i = ISOiStarts; i < ISOiEnds; i++) {
    if (ISOtoggleIcnMsrBtn) {
      developer.log('ISOtoggleIcnMsrBtn is true, stopping traversal at index $i', name: 'Traversal');
      portToMain.send(('LOG', 'ISOtoggleIcnMsrBtn is true, stopping traversal at index $i'));
      _isTraversing = false;
      portToMain.send(('STOPISOLATE', ''));
      return;
    }
    DateTime startTime = DateTime.now();
    jBtnRelease.clear();
    int notesTriggered = 0;
    for (int j = 1; j <= ISOnotesByBit; j++) {
      if (ISOcsvLst[i][j] != "") {
        String cellData = ISOcsvLst[i][j].toString();
        bool isShort = cellData.contains("*");
        int currentShortLongNum = isShort ? 2 : 1;
        if (isShort) {jBtnRelease.add(j);}
        playSound(ISOselectedtuningNum, j, currentShortLongNum, ISOnoteVolume, ISOextension);
        notesTriggered++;
      }
    }
    PBIT = i;
    ntState = ntState.copyWith(playingBit: PBIT);
    portToMain.send(ntState);
    int elapsed = DateTime.now().difference(startTime).inMilliseconds;
    int sleepTime = currentSpeed - elapsed;
    if (i % 10 == 0) {
      developer.log('Step $i: Triggered $notesTriggered notes, processing time: ${elapsed}ms', name: 'Traversal');
      portToMain.send(('LOG', 'Step $i: Triggered $notesTriggered notes'));
    }
    if (sleepTime > 0) {
      await Future.delayed(Duration(milliseconds: sleepTime));
    } else {
      await Future.delayed(Duration.zero);
    }
  }
  developer.log('Traversal completed. Cleaning up handles...', name: 'Traversal');
  portToMain.send(('LOG', 'Traversal completed. Cleaning up handles...'));
  _isTraversing = false;
  int cleanedHandles = 0;
  for (var entry in persistentHandles.entries) {
    final h = entry.value;
    final s = kSpriteData[entry.key];
    if (audioEngine.getIsValidVoiceHandle(h)) {
      audioEngine.setPause(h, true);
      audioEngine.setVolume(h, 0.0);
      if (s != null) audioEngine.seek(h, Duration(milliseconds: (s.start * 1000).toInt()));
      cleanedHandles++;
    }
  }
  developer.log('Cleanup finished. Cleaned $cleanedHandles handles.', name: 'Traversal');
  portToMain.send(('LOG', 'Cleanup finished. Cleaned $cleanedHandles handles.'));
  // persistentHandles.clear();
  // await preCacheAll();
}
