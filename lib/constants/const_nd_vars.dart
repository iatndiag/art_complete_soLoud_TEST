import 'package:flutter/foundation.dart';
/////////////////////////////////////////// Sprites: ////////////////////////////////////////////////////
class SpriteSegment {
  final double start;
  final double duration;
  const SpriteSegment(this.start, this.duration);
}
final Map<String, SpriteSegment> kSpriteData = {
  "000L": const SpriteSegment(0.000000, 1.285057),
  "01al": const SpriteSegment(1.285057, 1.357551),
  "01as": const SpriteSegment(2.642608, 0.994399),
  "02gl": const SpriteSegment(3.637007, 1.661655),
  "02gs": const SpriteSegment(5.298662, 1.001723),
  "03fl": const SpriteSegment(6.300385, 1.661656),
  "03fs": const SpriteSegment(7.962041, 0.995510),
  "04el": const SpriteSegment(8.957551, 1.661655),
  "04es": const SpriteSegment(10.619206, 0.994490),
  "05dl": const SpriteSegment(11.613696, 1.823311),
  "05ds": const SpriteSegment(13.437007, 0.997596),
  "06cl": const SpriteSegment(14.434603, 1.895828),
  "06cs": const SpriteSegment(16.330431, 0.997052),
  "07bl493": const SpriteSegment(17.327483, 2.067778),
  "07bs493": const SpriteSegment(19.395488, 1.099161),
  "07bl": const SpriteSegment(20.494649, 2.067551),
  "07bs": const SpriteSegment(22.562200, 1.099387),
  "08al": const SpriteSegment(23.661587, 2.036712),
  "08as": const SpriteSegment(25.698299, 1.100182),
  "09gl": const SpriteSegment(26.798481, 2.094739),
  "09gs": const SpriteSegment(28.893220, 1.758798),
  "10fl": const SpriteSegment(30.652018, 2.248050),
  "10fs": const SpriteSegment(32.900068, 1.636236),
  "11el": const SpriteSegment(34.536304, 2.204444),
  "11es": const SpriteSegment(36.740748, 1.102041),
  "12dl": const SpriteSegment(37.842789, 2.125760),
  "12ds": const SpriteSegment(39.968549, 1.107369),
  "13cl": const SpriteSegment(41.075918, 2.451111),
  "13cs": const SpriteSegment(43.527029, 1.006917),
  "14bl246": const SpriteSegment(44.533946, 2.581655),
  "14bs246": const SpriteSegment(47.115601, 1.398526),
  "14bl": const SpriteSegment(48.514127, 2.581882),
  "14bs": const SpriteSegment(51.096009, 1.398798),
  "15al": const SpriteSegment(52.494807, 2.896644),
  "15as": const SpriteSegment(55.391451, 1.398594),
  "16gl": const SpriteSegment(56.790045, 2.846780),
  "16gs": const SpriteSegment(59.636825, 1.398526),
  "17fl": const SpriteSegment(61.035351, 3.344059),
  "17fs": const SpriteSegment(64.379410, 1.392313),
  "18el": const SpriteSegment(65.771723, 3.029184),
  "18es": const SpriteSegment(68.800907, 1.392290),
  "19dl": const SpriteSegment(70.193197, 3.700363),
  "19ds": const SpriteSegment(73.893560, 1.392222),
  "20cl": const SpriteSegment(75.285782, 4.409161),
  "20cs": const SpriteSegment(79.694943, 1.392313),
  "21bl123": const SpriteSegment(81.087256, 4.409411),
  "21bs123": const SpriteSegment(85.496667, 1.392743),
  "21bl": const SpriteSegment(86.889410, 4.409660),
  "21bs": const SpriteSegment(91.299070, 1.798957),
  "22fl": const SpriteSegment(93.098027, 4.411247),
  "22fs": const SpriteSegment(97.509274, 1.395941),
};
/////////////////////////////////////////// end Sprites /////////////////////////////////////////////////////
/////////////////////////////////////////////// List krSnd (3d-List) ////////////////////////////////////////////
List<List> krSnd = [
  [
    ['01al830' , '01as830'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el622' , '04es622'] , ['05dl554' , '05ds554'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al415' , '08as415'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el311' , '11es311'] , ['12dl277' , '12ds277'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al207' , '15as207'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el155' , '18es155'] , ['19dl138' , '19ds138'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al882' , '01as882'] , ['02gl777' , '02gs777'] , ['03fl' , '03fs'] , ['04el661' , '04es661'] , ['05dl582' , '05ds582'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al441' , '08as441'] , ['09gl388' , '09gs388'] , ['10fl' , '10fs'] , ['11el330' , '11es330'] , ['12dl291' , '12ds291'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al220' , '15as220'] , ['16gl194' , '16gs194'] , ['17fl' , '17fs'] , ['18el165' , '18es165'] , ['19dl145' , '19ds145'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al' , '01as'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el' , '04es'] , ['05dl' , '05ds'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al' , '08as'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el' , '11es'] , ['12dl' , '12ds'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al' , '15as'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el' , '18es'] , ['19dl' , '19ds'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al' , '01as'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el' , '04es'] , ['05dl' , '05ds'] , ['06cl' , '06cs'] , ['07bl493' , '07bs493'] , ['08al' , '08as'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el' , '11es'] , ['12dl' , '12ds'] , ['13cl' , '13cs'] , ['14bl246' , '14bs246'] , ['15al' , '15as'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el' , '18es'] , ['19dl' , '19ds'] , ['20cl' , '20cs'] , ['21bl123' , '21bs123'] , ['22fl' , '22fs']
  ] , [
    ['01al' , '01as'] , ['02gl' , '02gs'] , ['03fl739' , '03fs739'] , ['04el' , '04es'] , ['05dl' , '05ds'] , ['06cl554' , '06cs554'] , ['07bl493' , '07bs493'] , ['08al' , '08as'] , ['09gl' , '09gs'] , ['10fl369' , '10fs369'] , ['11el' , '11es'] , ['12dl' , '12ds'] , ['13cl277' , '13cs277'] , ['14bl246' , '14bs246'] , ['15al' , '15as'] , ['16gl' , '16gs'] , ['17fl184' , '17fs184'] , ['18el' , '18es'] , ['19dl' , '19ds'] , ['20cl138' , '20cs138'] , ['21bl123' , '21bs123'] , ['22fl92' , '22fs92']
  ] , [
    ['01al' , '01as'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el661' , '04es661'] , ['05dl582' , '05ds582'] , ['06cl' , '06cs'] , ['07bl495' , '07bs495'] , ['08al441' , '08as441'] , ['09gl388' , '09gs388'] , ['10fl' , '10fs'] , ['11el330' , '11es330'] , ['12dl291' , '12ds291'] , ['13cl' , '13cs'] , ['14bl247' , '14bs247'] , ['15al220' , '15as220'] , ['16gl194' , '16gs194'] , ['17fl' , '17fs'] , ['18el165' , '18es165'] , ['19dl145' , '19ds145'] , ['20cl' , '20cs'] , ['21bl123' , '21bs123'] , ['22fl' , '22fs']
  ] , [
    ['01al' , '01as'] , ['02gl806' , '02gs806'] , ['03fl' , '03fs'] , ['04el651' , '04es651'] , ['05dl608' , '05ds608'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al' , '08as'] , ['09gl403' , '09gs403'] , ['10fl' , '10fs'] , ['11el325' , '11es325'] , ['12dl304' , '12ds304'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al' , '15as'] , ['16gl201' , '16gs201'] , ['17fl' , '17fs'] , ['18el162' , '18es162'] , ['19dl152' , '19ds152'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al872' , '01as872'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el653' , '04es653'] , ['05dl' , '05ds'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al436' , '08as436'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el325' , '11es325'] , ['12dl' , '12ds'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al218' , '15as218'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el163' , '18es163'] , ['19dl' , '19ds'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al842' , '01as842'] , ['02gl797' , '02gs797'] , ['03fl' , '03fs'] , ['04el631' , '04es631'] , ['05dl597' , '05ds597'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al421' , '08as421'] , ['09gl398' , '09gs398'] , ['10fl' , '10fs'] , ['11el315' , '11es315'] , ['12dl298' , '12ds298'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al210' , '15as210'] , ['16gl199' , '16gs199'] , ['17fl' , '17fs'] , ['18el157' , '18es157'] , ['19dl149' , '19ds149'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al830' , '01as830'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el622' , '04es622'] , ['05dl' , '05ds'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al415' , '08as415'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el311' , '11es311'] , ['12dl' , '12ds'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al207' , '15as207'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el155' , '18es155'] , ['19dl' , '19ds'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ] , [
    ['01al' , '01as'] , ['02gl' , '02gs'] , ['03fl' , '03fs'] , ['04el622' , '04es622'] , ['05dl' , '05ds'] , ['06cl' , '06cs'] , ['07bl' , '07bs'] , ['08al' , '08as'] , ['09gl' , '09gs'] , ['10fl' , '10fs'] , ['11el311' , '11es311'] , ['12dl' , '12ds'] , ['13cl' , '13cs'] , ['14bl' , '14bs'] , ['15al' , '15as'] , ['16gl' , '16gs'] , ['17fl' , '17fs'] , ['18el155' , '18es155'] , ['19dl' , '19ds'] , ['20cl' , '20cs'] , ['21bl' , '21bs'] , ['22fl' , '22fs']
  ]
];
//////////////////////////////////////////// end List krSnd (3d-List) ////////////////////////////////////////////
////////////////////////////////////// The Record - is a Solution to Data Serialisation: ///////////////////////////////////
///////////////////////////////////////////    Record Zero:   /////////////////////////////////////////////
// Universal container for communication Isolate -> Main
// event    is a String ("SYNC", "BTN_ON", "BTN_OFF", "STATUS")
// payload  is a Data   (either NtState, or BtnData, or int, or String)
// This is a RECORD, immutable Cortege, new Base Type, light-weight Object (this is Not a List, this is Not a Class Object)
typedef IsoMessage = (String event, dynamic payload);
//////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////    Record One:   //////////////////////////////////////////////
typedef NtState = ({
int rangeStart,
int rangeEnd,
int startBit,
int playingBit,
int tableChangeCount,
int msrTgl,
int tableChangeCount32,
int tableChangeCount64,
int tableChangeCount128,
int listener3264128,
int listener326464128,
int rngEndSlider,
int nTcolS,
int captionVariant0,
int captionVariant1,
int onTapCollision1,
int onTapCollision2,
int onTapCollision3,
});
final nt$ = ValueNotifier<NtState>((
rangeStart: 0,
rangeEnd: 0,
startBit: 0,
playingBit: 0,
tableChangeCount: 1,
msrTgl: 0,
tableChangeCount32: 1,
tableChangeCount64: 1,
tableChangeCount128: 1,
listener3264128: 32,
listener326464128: 3264,
rngEndSlider: 0,
nTcolS: 0,
captionVariant0: 1,
captionVariant1: 1,
onTapCollision1: 0,
onTapCollision2: 0,
onTapCollision3: 0,
));
extension CopyWith on NtState {
  NtState copyWith({
    int? rangeStart,
    int? rangeEnd,
    int? startBit,
    int? playingBit,
    int? tableChangeCount,
    int? msrTgl,
    int? tableChangeCount32,
    int? tableChangeCount64,
    int? tableChangeCount128,
    int? listener3264128,
    int? listener326464128,
    int? rngEndSlider,
    int? nTcolS,
    int? captionVariant0,
    int? captionVariant1,
    int? onTapCollision1,
    int? onTapCollision2,
    int? onTapCollision3,
  }) => (
  rangeStart: rangeStart ?? this.rangeStart,
  rangeEnd: rangeEnd ?? this.rangeEnd,
  startBit: startBit ?? this.startBit,
  playingBit: playingBit ?? this.playingBit,
  tableChangeCount: tableChangeCount ?? this.tableChangeCount,
  msrTgl: msrTgl ?? this.msrTgl,
  tableChangeCount32: tableChangeCount32 ?? this.tableChangeCount32,
  tableChangeCount64: tableChangeCount64 ?? this.tableChangeCount64,
  tableChangeCount128: tableChangeCount128 ?? this.tableChangeCount128,
  listener3264128: listener3264128 ?? this.listener3264128,
  listener326464128: listener326464128 ?? this.listener326464128,
  rngEndSlider: rngEndSlider ?? this.rngEndSlider,
  nTcolS: nTcolS ?? this.nTcolS,
  captionVariant0: captionVariant0 ?? this.captionVariant0,
  captionVariant1: captionVariant1 ?? this.captionVariant1,
  onTapCollision1: onTapCollision1 ?? this.onTapCollision1,
  onTapCollision2: onTapCollision2 ?? this.onTapCollision2,
  onTapCollision3: onTapCollision3 ?? this.onTapCollision3,
  );
}
void initNtState({
  int? rngEnd,
  int? isSwitched_32_64_128,
  int? mode_3264_or_64128,
  int? nTcolS,
}) {
  nt$.value = nt$.value.copyWith(
    rangeEnd: rngEnd,
    listener3264128: isSwitched_32_64_128,
    listener326464128: mode_3264_or_64128,
    nTcolS: nTcolS,
  );
}
/////////////////////////////////////////// end Record One //////////////////////////////////////////////
int ISOmsrTgl = 0;
int ISOisSwitched_32_64_128 = 64;
int ISOonTapCollisionPrevention_1 = 0;
int ISOiStarts = 1;
int ISOiEnds = 64;
List ISOjBtnRelease = [];
int ISOnotesByBit = 21;
bool ISOrngExtend = false;
bool ISOtoggleIcnMsrBtn = false;
bool ISOfromTheBegin = false;       
int ISOshortOrLongNum = 1;          
int ISOselectedtuningNum = 1;       
double ISOnoteVolume = 0.9;         
int ISOextension = 1;               
double ISOcrntSldrValT = 1;            
double ISOtempoCoeff = 1.0;            
bool ISOcnslDelay1Ntfr = false;        
List<Map<String, bool>> ISObuttonsNotifier = [];
Map<String, String> cachedFilesPaths = {};
//////////////////////////////////////////////////////////////////////////////////////////////////////////
List<List<dynamic>> ISOcsvLst = [
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'F'],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'B', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'C', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'D', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'E', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'F', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'G', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', 'B', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', 'C', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', 'D', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', 'E', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', 'f', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', 'g', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', 'a', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', 'b', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', 'c', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', 'd', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', 'e', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', 'f', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', 'g', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', 'a', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['^', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', 'a', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', 'g', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', 'f', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', 'e', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', 'd', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', 'c', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', 'b', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', 'a', '', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', 'g', '', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', 'f', '', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', 'E', '', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', 'D', '', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', 'C', '', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', 'B', '', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A', '', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'G', '', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'F', '', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'E', '', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'D', '', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'C', '', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'B', ''],
  ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'F']
];
//////////////////////////////////////////////////////////////////////////////////////////////////////////