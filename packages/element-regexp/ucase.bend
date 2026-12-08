import Base
import ./uprops.bend as Up

# Generated (gen_ucase.mjs) from V8's toUpperCase / toLowerCase (Node 22.17.0, V8 12.4.254.21-node.26,
# ICU 77.1, Unicode 16.0): do not edit. upper: 1450 code points in 199 runs,
# 102 specials; lower: 1459 in 186 runs, 1 specials.

# c in lo..hi, every step-th from lo, maps to c + d (neg: c - d)
type CM is Data:
  CTip{}
  CNode{lo: U32, hi: U32, step: U32, neg: Bool, d: U32, l: CM, r: CM}

# a code point that maps to several
type SM is Data:
  STip{}
  SNode{c: U32, s: String, l: SM, r: SM}

def up_runs_1() -> CM:
  CNode{181, 181, 1, False{}, 743, CTip{}, CTip{}}

def up_runs_2() -> CM:
  CNode{255, 255, 1, False{}, 121, CTip{}, CTip{}}

def up_runs_3() -> CM:
  CNode{307, 311, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_4() -> CM:
  CNode{378, 382, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_5() -> CM:
  CNode{387, 389, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_6() -> CM:
  CNode{402, 402, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_7() -> CM:
  CNode{410, 410, 1, False{}, 163, CTip{}, CTip{}}

def up_runs_8() -> CM:
  CNode{414, 414, 1, False{}, 130, CTip{}, CTip{}}

def up_runs_9() -> CM:
  CNode{424, 424, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_0() -> CM:
  CNode{383, 383, 1, True{}, 300, CNode{257, 303, 2, True{}, 1, CNode{224, 246, 1, True{}, 32, CNode{97, 122, 1, True{}, 32, CTip{}, up_runs_1()}, CNode{248, 254, 1, True{}, 32, CTip{}, up_runs_2()}}, CNode{314, 328, 2, True{}, 1, CNode{305, 305, 1, True{}, 232, CTip{}, up_runs_3()}, CNode{331, 375, 2, True{}, 1, CTip{}, up_runs_4()}}}, CNode{405, 405, 1, False{}, 97, CNode{392, 392, 1, True{}, 1, CNode{384, 384, 1, False{}, 195, CTip{}, up_runs_5()}, CNode{396, 396, 1, True{}, 1, CTip{}, up_runs_6()}}, CNode{411, 411, 1, False{}, 42561, CNode{409, 409, 1, True{}, 1, CTip{}, up_runs_7()}, CNode{417, 421, 2, True{}, 1, up_runs_8(), up_runs_9()}}}}

def up_runs_11() -> CM:
  CNode{436, 438, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_12() -> CM:
  CNode{447, 447, 1, False{}, 56, CTip{}, CTip{}}

def up_runs_13() -> CM:
  CNode{456, 456, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_14() -> CM:
  CNode{460, 460, 1, True{}, 2, CTip{}, CTip{}}

def up_runs_15() -> CM:
  CNode{479, 495, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_16() -> CM:
  CNode{501, 501, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_17() -> CM:
  CNode{572, 572, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_18() -> CM:
  CNode{578, 578, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_19() -> CM:
  CNode{592, 592, 1, False{}, 10783, CTip{}, CTip{}}

def up_runs_10() -> CM:
  CNode{462, 476, 2, True{}, 1, CNode{453, 453, 1, True{}, 1, CNode{441, 441, 1, True{}, 1, CNode{432, 432, 1, True{}, 1, CTip{}, up_runs_11()}, CNode{445, 445, 1, True{}, 1, CTip{}, up_runs_12()}}, CNode{457, 457, 1, True{}, 2, CNode{454, 454, 1, True{}, 2, CTip{}, up_runs_13()}, CNode{459, 459, 1, True{}, 1, CTip{}, up_runs_14()}}}, CNode{505, 543, 2, True{}, 1, CNode{498, 498, 1, True{}, 1, CNode{477, 477, 1, True{}, 79, CTip{}, up_runs_15()}, CNode{499, 499, 1, True{}, 2, CTip{}, up_runs_16()}}, CNode{575, 576, 1, False{}, 10815, CNode{547, 563, 2, True{}, 1, CTip{}, up_runs_17()}, CNode{583, 591, 2, True{}, 1, up_runs_18(), up_runs_19()}}}}

def up_runs_21() -> CM:
  CNode{595, 595, 1, True{}, 210, CTip{}, CTip{}}

def up_runs_22() -> CM:
  CNode{601, 601, 1, True{}, 202, CTip{}, CTip{}}

def up_runs_23() -> CM:
  CNode{608, 608, 1, True{}, 205, CTip{}, CTip{}}

def up_runs_24() -> CM:
  CNode{612, 612, 1, False{}, 42343, CTip{}, CTip{}}

def up_runs_25() -> CM:
  CNode{616, 616, 1, True{}, 209, CTip{}, CTip{}}

def up_runs_26() -> CM:
  CNode{619, 619, 1, False{}, 10743, CTip{}, CTip{}}

def up_runs_27() -> CM:
  CNode{625, 625, 1, False{}, 10749, CTip{}, CTip{}}

def up_runs_28() -> CM:
  CNode{629, 629, 1, True{}, 214, CTip{}, CTip{}}

def up_runs_29() -> CM:
  CNode{640, 640, 1, True{}, 218, CTip{}, CTip{}}

def up_runs_20() -> CM:
  CNode{613, 613, 1, False{}, 42280, CNode{603, 603, 1, True{}, 203, CNode{596, 596, 1, True{}, 206, CNode{594, 594, 1, False{}, 10782, CTip{}, up_runs_21()}, CNode{598, 599, 1, True{}, 205, CTip{}, up_runs_22()}}, CNode{609, 609, 1, False{}, 42315, CNode{604, 604, 1, False{}, 42319, CTip{}, up_runs_23()}, CNode{611, 611, 1, True{}, 207, CTip{}, up_runs_24()}}}, CNode{620, 620, 1, False{}, 42305, CNode{617, 617, 1, True{}, 211, CNode{614, 614, 1, False{}, 42308, CTip{}, up_runs_25()}, CNode{618, 618, 1, False{}, 42308, CTip{}, up_runs_26()}}, CNode{626, 626, 1, True{}, 213, CNode{623, 623, 1, True{}, 211, CTip{}, up_runs_27()}, CNode{637, 637, 1, False{}, 10727, up_runs_28(), up_runs_29()}}}}

def up_runs_31() -> CM:
  CNode{647, 647, 1, False{}, 42282, CTip{}, CTip{}}

def up_runs_32() -> CM:
  CNode{650, 651, 1, True{}, 217, CTip{}, CTip{}}

def up_runs_33() -> CM:
  CNode{669, 669, 1, False{}, 42261, CTip{}, CTip{}}

def up_runs_34() -> CM:
  CNode{881, 883, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_35() -> CM:
  CNode{940, 940, 1, True{}, 38, CTip{}, CTip{}}

def up_runs_36() -> CM:
  CNode{962, 962, 1, True{}, 31, CTip{}, CTip{}}

def up_runs_37() -> CM:
  CNode{973, 974, 1, True{}, 63, CTip{}, CTip{}}

def up_runs_38() -> CM:
  CNode{977, 977, 1, True{}, 57, CTip{}, CTip{}}

def up_runs_39() -> CM:
  CNode{982, 982, 1, True{}, 54, CTip{}, CTip{}}

def up_runs_30() -> CM:
  CNode{887, 887, 1, True{}, 1, CNode{652, 652, 1, True{}, 71, CNode{648, 648, 1, True{}, 218, CNode{643, 643, 1, True{}, 218, CTip{}, up_runs_31()}, CNode{649, 649, 1, True{}, 69, CTip{}, up_runs_32()}}, CNode{670, 670, 1, False{}, 42258, CNode{658, 658, 1, True{}, 219, CTip{}, up_runs_33()}, CNode{837, 837, 1, False{}, 84, CTip{}, up_runs_34()}}}, CNode{963, 971, 1, True{}, 32, CNode{941, 943, 1, True{}, 37, CNode{891, 893, 1, False{}, 130, CTip{}, up_runs_35()}, CNode{945, 961, 1, True{}, 32, CTip{}, up_runs_36()}}, CNode{976, 976, 1, True{}, 62, CNode{972, 972, 1, True{}, 64, CTip{}, up_runs_37()}, CNode{981, 981, 1, True{}, 47, up_runs_38(), up_runs_39()}}}}

def up_runs_41() -> CM:
  CNode{1008, 1008, 1, True{}, 86, CTip{}, CTip{}}

def up_runs_42() -> CM:
  CNode{1011, 1011, 1, True{}, 116, CTip{}, CTip{}}

def up_runs_43() -> CM:
  CNode{1019, 1019, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_44() -> CM:
  CNode{1121, 1153, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_45() -> CM:
  CNode{1231, 1231, 1, True{}, 15, CTip{}, CTip{}}

def up_runs_46() -> CM:
  CNode{4304, 4346, 1, False{}, 3008, CTip{}, CTip{}}

def up_runs_47() -> CM:
  CNode{7296, 7296, 1, True{}, 6254, CTip{}, CTip{}}

def up_runs_48() -> CM:
  CNode{7298, 7298, 1, True{}, 6244, CTip{}, CTip{}}

def up_runs_49() -> CM:
  CNode{7301, 7301, 1, True{}, 6243, CTip{}, CTip{}}

def up_runs_40() -> CM:
  CNode{1163, 1215, 2, True{}, 1, CNode{1013, 1013, 1, True{}, 96, CNode{1009, 1009, 1, True{}, 80, CNode{985, 1007, 2, True{}, 1, CTip{}, up_runs_41()}, CNode{1010, 1010, 1, False{}, 7, CTip{}, up_runs_42()}}, CNode{1072, 1103, 1, True{}, 32, CNode{1016, 1016, 1, True{}, 1, CTip{}, up_runs_43()}, CNode{1104, 1119, 1, True{}, 80, CTip{}, up_runs_44()}}}, CNode{4349, 4351, 1, False{}, 3008, CNode{1233, 1327, 2, True{}, 1, CNode{1218, 1230, 2, True{}, 1, CTip{}, up_runs_45()}, CNode{1377, 1414, 1, True{}, 48, CTip{}, up_runs_46()}}, CNode{7297, 7297, 1, True{}, 6253, CNode{5112, 5117, 1, True{}, 8, CTip{}, up_runs_47()}, CNode{7299, 7300, 1, True{}, 6242, up_runs_48(), up_runs_49()}}}}

def up_runs_51() -> CM:
  CNode{7304, 7304, 1, False{}, 35266, CTip{}, CTip{}}

def up_runs_52() -> CM:
  CNode{7549, 7549, 1, False{}, 3814, CTip{}, CTip{}}

def up_runs_53() -> CM:
  CNode{7835, 7835, 1, True{}, 59, CTip{}, CTip{}}

def up_runs_54() -> CM:
  CNode{7952, 7957, 1, False{}, 8, CTip{}, CTip{}}

def up_runs_55() -> CM:
  CNode{8000, 8005, 1, False{}, 8, CTip{}, CTip{}}

def up_runs_56() -> CM:
  CNode{8048, 8049, 1, False{}, 74, CTip{}, CTip{}}

def up_runs_57() -> CM:
  CNode{8056, 8057, 1, False{}, 128, CTip{}, CTip{}}

def up_runs_58() -> CM:
  CNode{8060, 8061, 1, False{}, 126, CTip{}, CTip{}}

def up_runs_59() -> CM:
  CNode{8126, 8126, 1, True{}, 7205, CTip{}, CTip{}}

def up_runs_50() -> CM:
  CNode{7968, 7975, 1, False{}, 8, CNode{7566, 7566, 1, False{}, 35384, CNode{7306, 7306, 1, True{}, 1, CNode{7303, 7303, 1, True{}, 6181, CTip{}, up_runs_51()}, CNode{7545, 7545, 1, False{}, 35332, CTip{}, up_runs_52()}}, CNode{7841, 7935, 2, True{}, 1, CNode{7681, 7829, 2, True{}, 1, CTip{}, up_runs_53()}, CNode{7936, 7943, 1, False{}, 8, CTip{}, up_runs_54()}}}, CNode{8050, 8053, 1, False{}, 86, CNode{8017, 8023, 2, False{}, 8, CNode{7984, 7991, 1, False{}, 8, CTip{}, up_runs_55()}, CNode{8032, 8039, 1, False{}, 8, CTip{}, up_runs_56()}}, CNode{8058, 8059, 1, False{}, 112, CNode{8054, 8055, 1, False{}, 100, CTip{}, up_runs_57()}, CNode{8112, 8113, 1, False{}, 8, up_runs_58(), up_runs_59()}}}}

def up_runs_61() -> CM:
  CNode{8165, 8165, 1, False{}, 7, CTip{}, CTip{}}

def up_runs_62() -> CM:
  CNode{8580, 8580, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_63() -> CM:
  CNode{11361, 11361, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_64() -> CM:
  CNode{11368, 11372, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_65() -> CM:
  CNode{11393, 11491, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_66() -> CM:
  CNode{11520, 11557, 1, True{}, 7264, CTip{}, CTip{}}

def up_runs_67() -> CM:
  CNode{42561, 42605, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_68() -> CM:
  CNode{42787, 42799, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_69() -> CM:
  CNode{42874, 42876, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_60() -> CM:
  CNode{11379, 11379, 1, True{}, 1, CNode{9424, 9449, 1, True{}, 26, CNode{8526, 8526, 1, True{}, 28, CNode{8160, 8161, 1, False{}, 8, CTip{}, up_runs_61()}, CNode{8560, 8575, 1, True{}, 16, CTip{}, up_runs_62()}}, CNode{11365, 11365, 1, True{}, 10795, CNode{11312, 11359, 1, True{}, 48, CTip{}, up_runs_63()}, CNode{11366, 11366, 1, True{}, 10792, CTip{}, up_runs_64()}}}, CNode{11559, 11559, 1, True{}, 7264, CNode{11500, 11502, 2, True{}, 1, CNode{11382, 11382, 1, True{}, 1, CTip{}, up_runs_65()}, CNode{11507, 11507, 1, True{}, 1, CTip{}, up_runs_66()}}, CNode{42625, 42651, 2, True{}, 1, CNode{11565, 11565, 1, True{}, 7264, CTip{}, up_runs_67()}, CNode{42803, 42863, 2, True{}, 1, up_runs_68(), up_runs_69()}}}}

def up_runs_71() -> CM:
  CNode{42897, 42899, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_72() -> CM:
  CNode{42933, 42947, 2, True{}, 1, CTip{}, CTip{}}

def up_runs_73() -> CM:
  CNode{42961, 42961, 1, True{}, 1, CTip{}, CTip{}}

def up_runs_74() -> CM:
  CNode{43859, 43859, 1, True{}, 928, CTip{}, CTip{}}

def up_runs_75() -> CM:
  CNode{66600, 66639, 1, True{}, 40, CTip{}, CTip{}}

def up_runs_76() -> CM:
  CNode{66979, 66993, 1, True{}, 39, CTip{}, CTip{}}

def up_runs_77() -> CM:
  CNode{68800, 68850, 1, True{}, 64, CTip{}, CTip{}}

def up_runs_78() -> CM:
  CNode{71872, 71903, 1, True{}, 32, CTip{}, CTip{}}

def up_runs_79() -> CM:
  CNode{125218, 125251, 1, True{}, 34, CTip{}, CTip{}}

def up_runs_70() -> CM:
  CNode{43888, 43967, 1, True{}, 38864, CNode{42952, 42954, 2, True{}, 1, CNode{42900, 42900, 1, False{}, 48, CNode{42892, 42892, 1, True{}, 1, CTip{}, up_runs_71()}, CNode{42903, 42921, 2, True{}, 1, CTip{}, up_runs_72()}}, CNode{42967, 42971, 2, True{}, 1, CNode{42957, 42957, 1, True{}, 1, CTip{}, up_runs_73()}, CNode{42998, 42998, 1, True{}, 1, CTip{}, up_runs_74()}}}, CNode{66995, 67001, 1, True{}, 39, CNode{66776, 66811, 1, True{}, 40, CNode{65345, 65370, 1, True{}, 32, CTip{}, up_runs_75()}, CNode{66967, 66977, 1, True{}, 39, CTip{}, up_runs_76()}}, CNode{68976, 68997, 1, True{}, 32, CNode{67003, 67004, 1, True{}, 39, CTip{}, up_runs_77()}, CNode{93792, 93823, 1, True{}, 32, up_runs_78(), up_runs_79()}}}}

def up_runs() -> CM:
  CNode{983, 983, 1, True{}, 8, CNode{593, 593, 1, False{}, 10780, CNode{429, 429, 1, True{}, 1, up_runs_0(), up_runs_10()}, CNode{642, 642, 1, False{}, 42307, up_runs_20(), up_runs_30()}}, CNode{8144, 8145, 1, False{}, 8, CNode{7302, 7302, 1, True{}, 6236, up_runs_40(), up_runs_50()}, CNode{42879, 42887, 2, True{}, 1, up_runs_60(), up_runs_70()}}}

def lo_runs_81() -> CM:
  CNode{256, 302, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_82() -> CM:
  CNode{330, 374, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_83() -> CM:
  CNode{385, 385, 1, False{}, 210, CTip{}, CTip{}}

def lo_runs_84() -> CM:
  CNode{391, 391, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_85() -> CM:
  CNode{398, 398, 1, False{}, 79, CTip{}, CTip{}}

def lo_runs_86() -> CM:
  CNode{401, 401, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_87() -> CM:
  CNode{406, 406, 1, False{}, 211, CTip{}, CTip{}}

def lo_runs_80() -> CM:
  CNode{386, 388, 2, False{}, 1, CNode{306, 310, 2, False{}, 1, CNode{192, 214, 1, False{}, 32, CNode{65, 90, 1, False{}, 32, CTip{}, CTip{}}, CNode{216, 222, 1, False{}, 32, CTip{}, lo_runs_81()}}, CNode{376, 376, 1, True{}, 121, CNode{313, 327, 2, False{}, 1, CTip{}, lo_runs_82()}, CNode{377, 381, 2, False{}, 1, CTip{}, lo_runs_83()}}}, CNode{399, 399, 1, False{}, 202, CNode{393, 394, 1, False{}, 205, CNode{390, 390, 1, False{}, 206, CTip{}, lo_runs_84()}, CNode{395, 395, 1, False{}, 1, CTip{}, lo_runs_85()}}, CNode{403, 403, 1, False{}, 205, CNode{400, 400, 1, False{}, 203, CTip{}, lo_runs_86()}, CNode{404, 404, 1, False{}, 207, CTip{}, lo_runs_87()}}}}

def lo_runs_89() -> CM:
  CNode{415, 415, 1, False{}, 214, CTip{}, CTip{}}

def lo_runs_90() -> CM:
  CNode{423, 423, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_91() -> CM:
  CNode{430, 430, 1, False{}, 218, CTip{}, CTip{}}

def lo_runs_92() -> CM:
  CNode{435, 437, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_93() -> CM:
  CNode{444, 444, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_94() -> CM:
  CNode{455, 455, 1, False{}, 2, CTip{}, CTip{}}

def lo_runs_95() -> CM:
  CNode{459, 475, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_88() -> CM:
  CNode{431, 431, 1, False{}, 1, CNode{416, 420, 2, False{}, 1, CNode{412, 412, 1, False{}, 211, CNode{408, 408, 1, False{}, 1, CTip{}, CTip{}}, CNode{413, 413, 1, False{}, 213, CTip{}, lo_runs_89()}}, CNode{425, 425, 1, False{}, 218, CNode{422, 422, 1, False{}, 218, CTip{}, lo_runs_90()}, CNode{428, 428, 1, False{}, 1, CTip{}, lo_runs_91()}}}, CNode{452, 452, 1, False{}, 2, CNode{439, 439, 1, False{}, 219, CNode{433, 434, 1, False{}, 217, CTip{}, lo_runs_92()}, CNode{440, 440, 1, False{}, 1, CTip{}, lo_runs_93()}}, CNode{456, 456, 1, False{}, 1, CNode{453, 453, 1, False{}, 1, CTip{}, lo_runs_94()}, CNode{458, 458, 1, False{}, 2, CTip{}, lo_runs_95()}}}}

def lo_runs_97() -> CM:
  CNode{503, 503, 1, True{}, 56, CTip{}, CTip{}}

def lo_runs_98() -> CM:
  CNode{546, 562, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_99() -> CM:
  CNode{573, 573, 1, True{}, 163, CTip{}, CTip{}}

def lo_runs_100() -> CM:
  CNode{579, 579, 1, True{}, 195, CTip{}, CTip{}}

def lo_runs_101() -> CM:
  CNode{582, 590, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_102() -> CM:
  CNode{895, 895, 1, False{}, 116, CTip{}, CTip{}}

def lo_runs_103() -> CM:
  CNode{908, 908, 1, False{}, 64, CTip{}, CTip{}}

def lo_runs_96() -> CM:
  CNode{574, 574, 1, False{}, 10792, CNode{504, 542, 2, False{}, 1, CNode{498, 500, 2, False{}, 1, CNode{497, 497, 1, False{}, 2, CTip{}, CTip{}}, CNode{502, 502, 1, True{}, 97, CTip{}, lo_runs_97()}}, CNode{570, 570, 1, False{}, 10795, CNode{544, 544, 1, True{}, 130, CTip{}, lo_runs_98()}, CNode{571, 571, 1, False{}, 1, CTip{}, lo_runs_99()}}}, CNode{880, 882, 2, False{}, 1, CNode{580, 580, 1, False{}, 69, CNode{577, 577, 1, False{}, 1, CTip{}, lo_runs_100()}, CNode{581, 581, 1, False{}, 71, CTip{}, lo_runs_101()}}, CNode{902, 902, 1, False{}, 38, CNode{886, 886, 1, False{}, 1, CTip{}, lo_runs_102()}, CNode{904, 906, 1, False{}, 37, CTip{}, lo_runs_103()}}}}

def lo_runs_105() -> CM:
  CNode{931, 939, 1, False{}, 32, CTip{}, CTip{}}

def lo_runs_106() -> CM:
  CNode{1012, 1012, 1, True{}, 60, CTip{}, CTip{}}

def lo_runs_107() -> CM:
  CNode{1018, 1018, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_108() -> CM:
  CNode{1040, 1071, 1, False{}, 32, CTip{}, CTip{}}

def lo_runs_109() -> CM:
  CNode{1216, 1216, 1, False{}, 15, CTip{}, CTip{}}

def lo_runs_110() -> CM:
  CNode{1329, 1366, 1, False{}, 48, CTip{}, CTip{}}

def lo_runs_111() -> CM:
  CNode{4301, 4301, 1, False{}, 7264, CTip{}, CTip{}}

def lo_runs_112() -> CM:
  CNode{7305, 7305, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_104() -> CM:
  CNode{1120, 1152, 2, False{}, 1, CNode{1015, 1015, 1, False{}, 1, CNode{975, 975, 1, False{}, 8, CNode{913, 929, 1, False{}, 32, CTip{}, lo_runs_105()}, CNode{984, 1006, 2, False{}, 1, CTip{}, lo_runs_106()}}, CNode{1021, 1023, 1, True{}, 130, CNode{1017, 1017, 1, True{}, 7, CTip{}, lo_runs_107()}, CNode{1024, 1039, 1, False{}, 80, CTip{}, lo_runs_108()}}}, CNode{4256, 4293, 1, False{}, 7264, CNode{1217, 1229, 2, False{}, 1, CNode{1162, 1214, 2, False{}, 1, CTip{}, lo_runs_109()}, CNode{1232, 1326, 2, False{}, 1, CTip{}, lo_runs_110()}}, CNode{5024, 5103, 1, False{}, 38864, CNode{4295, 4295, 1, False{}, 7264, CTip{}, lo_runs_111()}, CNode{5104, 5109, 1, False{}, 8, CTip{}, lo_runs_112()}}}}

def lo_runs_114() -> CM:
  CNode{7840, 7934, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_115() -> CM:
  CNode{7976, 7983, 1, True{}, 8, CTip{}, CTip{}}

def lo_runs_116() -> CM:
  CNode{8025, 8031, 2, True{}, 8, CTip{}, CTip{}}

def lo_runs_117() -> CM:
  CNode{8088, 8095, 1, True{}, 8, CTip{}, CTip{}}

def lo_runs_118() -> CM:
  CNode{8122, 8123, 1, True{}, 74, CTip{}, CTip{}}

def lo_runs_119() -> CM:
  CNode{8140, 8140, 1, True{}, 9, CTip{}, CTip{}}

def lo_runs_120() -> CM:
  CNode{8168, 8169, 1, True{}, 8, CTip{}, CTip{}}

def lo_runs_113() -> CM:
  CNode{8040, 8047, 1, True{}, 8, CNode{7944, 7951, 1, True{}, 8, CNode{7680, 7828, 2, False{}, 1, CNode{7357, 7359, 1, True{}, 3008, CTip{}, CTip{}}, CNode{7838, 7838, 1, True{}, 7615, CTip{}, lo_runs_114()}}, CNode{7992, 7999, 1, True{}, 8, CNode{7960, 7965, 1, True{}, 8, CTip{}, lo_runs_115()}, CNode{8008, 8013, 1, True{}, 8, CTip{}, lo_runs_116()}}}, CNode{8124, 8124, 1, True{}, 9, CNode{8104, 8111, 1, True{}, 8, CNode{8072, 8079, 1, True{}, 8, CTip{}, lo_runs_117()}, CNode{8120, 8121, 1, True{}, 8, CTip{}, lo_runs_118()}}, CNode{8152, 8153, 1, True{}, 8, CNode{8136, 8139, 1, True{}, 86, CTip{}, lo_runs_119()}, CNode{8154, 8155, 1, True{}, 100, CTip{}, lo_runs_120()}}}}

def lo_runs_122() -> CM:
  CNode{8184, 8185, 1, True{}, 128, CTip{}, CTip{}}

def lo_runs_123() -> CM:
  CNode{8486, 8486, 1, True{}, 7517, CTip{}, CTip{}}

def lo_runs_124() -> CM:
  CNode{8498, 8498, 1, False{}, 28, CTip{}, CTip{}}

def lo_runs_125() -> CM:
  CNode{9398, 9423, 1, False{}, 26, CTip{}, CTip{}}

def lo_runs_126() -> CM:
  CNode{11362, 11362, 1, True{}, 10743, CTip{}, CTip{}}

def lo_runs_127() -> CM:
  CNode{11367, 11371, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_128() -> CM:
  CNode{11375, 11375, 1, True{}, 10783, CTip{}, CTip{}}

def lo_runs_129() -> CM:
  CNode{11381, 11381, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_121() -> CM:
  CNode{11264, 11311, 1, False{}, 48, CNode{8490, 8490, 1, True{}, 8383, CNode{8186, 8187, 1, True{}, 126, CNode{8172, 8172, 1, True{}, 7, CTip{}, lo_runs_122()}, CNode{8188, 8188, 1, True{}, 9, CTip{}, lo_runs_123()}}, CNode{8544, 8559, 1, False{}, 16, CNode{8491, 8491, 1, True{}, 8262, CTip{}, lo_runs_124()}, CNode{8579, 8579, 1, False{}, 1, CTip{}, lo_runs_125()}}}, CNode{11373, 11373, 1, True{}, 10780, CNode{11363, 11363, 1, True{}, 3814, CNode{11360, 11360, 1, False{}, 1, CTip{}, lo_runs_126()}, CNode{11364, 11364, 1, True{}, 10727, CTip{}, lo_runs_127()}}, CNode{11376, 11376, 1, True{}, 10782, CNode{11374, 11374, 1, True{}, 10749, CTip{}, lo_runs_128()}, CNode{11378, 11378, 1, False{}, 1, CTip{}, lo_runs_129()}}}}

def lo_runs_131() -> CM:
  CNode{42560, 42604, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_132() -> CM:
  CNode{42802, 42862, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_133() -> CM:
  CNode{42878, 42886, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_134() -> CM:
  CNode{42896, 42898, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_135() -> CM:
  CNode{42923, 42923, 1, True{}, 42319, CTip{}, CTip{}}

def lo_runs_136() -> CM:
  CNode{42926, 42926, 1, True{}, 42308, CTip{}, CTip{}}

def lo_runs_137() -> CM:
  CNode{42930, 42930, 1, True{}, 42261, CTip{}, CTip{}}

def lo_runs_130() -> CM:
  CNode{42891, 42891, 1, False{}, 1, CNode{42624, 42650, 2, False{}, 1, CNode{11499, 11501, 2, False{}, 1, CNode{11392, 11490, 2, False{}, 1, CTip{}, CTip{}}, CNode{11506, 11506, 1, False{}, 1, CTip{}, lo_runs_131()}}, CNode{42873, 42875, 2, False{}, 1, CNode{42786, 42798, 2, False{}, 1, CTip{}, lo_runs_132()}, CNode{42877, 42877, 1, True{}, 35332, CTip{}, lo_runs_133()}}}, CNode{42924, 42924, 1, True{}, 42315, CNode{42902, 42920, 2, False{}, 1, CNode{42893, 42893, 1, True{}, 42280, CTip{}, lo_runs_134()}, CNode{42922, 42922, 1, True{}, 42308, CTip{}, lo_runs_135()}}, CNode{42928, 42928, 1, True{}, 42258, CNode{42925, 42925, 1, True{}, 42305, CTip{}, lo_runs_136()}, CNode{42929, 42929, 1, True{}, 42282, CTip{}, lo_runs_137()}}}}

def lo_runs_139() -> CM:
  CNode{42948, 42948, 1, True{}, 48, CTip{}, CTip{}}

def lo_runs_140() -> CM:
  CNode{42951, 42953, 2, False{}, 1, CTip{}, CTip{}}

def lo_runs_141() -> CM:
  CNode{42960, 42960, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_142() -> CM:
  CNode{42997, 42997, 1, False{}, 1, CTip{}, CTip{}}

def lo_runs_143() -> CM:
  CNode{66736, 66771, 1, False{}, 40, CTip{}, CTip{}}

def lo_runs_144() -> CM:
  CNode{66956, 66962, 1, False{}, 39, CTip{}, CTip{}}

def lo_runs_145() -> CM:
  CNode{68944, 68965, 1, False{}, 32, CTip{}, CTip{}}

def lo_runs_146() -> CM:
  CNode{125184, 125217, 1, False{}, 34, CTip{}, CTip{}}

def lo_runs_138() -> CM:
  CNode{65313, 65338, 1, False{}, 32, CNode{42955, 42955, 1, True{}, 42343, CNode{42949, 42949, 1, True{}, 42307, CNode{42932, 42946, 2, False{}, 1, CTip{}, lo_runs_139()}, CNode{42950, 42950, 1, True{}, 35384, CTip{}, lo_runs_140()}}, CNode{42966, 42970, 2, False{}, 1, CNode{42956, 42956, 1, False{}, 1, CTip{}, lo_runs_141()}, CNode{42972, 42972, 1, True{}, 42561, CTip{}, lo_runs_142()}}}, CNode{66964, 66965, 1, False{}, 39, CNode{66928, 66938, 1, False{}, 39, CNode{66560, 66599, 1, False{}, 40, CTip{}, lo_runs_143()}, CNode{66940, 66954, 1, False{}, 39, CTip{}, lo_runs_144()}}, CNode{71840, 71871, 1, False{}, 32, CNode{68736, 68786, 1, False{}, 64, CTip{}, lo_runs_145()}, CNode{93760, 93791, 1, False{}, 32, CTip{}, lo_runs_146()}}}}

def lo_runs() -> CM:
  CNode{7312, 7354, 1, True{}, 3008, CNode{478, 494, 2, False{}, 1, CNode{407, 407, 1, False{}, 209, lo_runs_80(), lo_runs_88()}, CNode{910, 911, 1, False{}, 63, lo_runs_96(), lo_runs_104()}}, CNode{11390, 11391, 1, True{}, 10815, CNode{8170, 8171, 1, True{}, 112, lo_runs_113(), lo_runs_121()}, CNode{42931, 42931, 1, False{}, 928, lo_runs_130(), lo_runs_138()}}}

def up_special_147() -> SM:
  SNode{1415, SCon{Char.from_u32(1333), SCon{Char.from_u32(1362), SNil{}}}, SNode{496, SCon{Char.from_u32(74), SCon{Char.from_u32(780), SNil{}}}, SNode{223, SCon{Char.from_u32(83), SCon{Char.from_u32(83), SNil{}}}, STip{}, SNode{329, SCon{Char.from_u32(700), SCon{Char.from_u32(78), SNil{}}}, STip{}, STip{}}}, SNode{912, SCon{Char.from_u32(921), SCon{Char.from_u32(776), SCon{Char.from_u32(769), SNil{}}}}, STip{}, SNode{944, SCon{Char.from_u32(933), SCon{Char.from_u32(776), SCon{Char.from_u32(769), SNil{}}}}, STip{}, STip{}}}}, SNode{7832, SCon{Char.from_u32(87), SCon{Char.from_u32(778), SNil{}}}, SNode{7830, SCon{Char.from_u32(72), SCon{Char.from_u32(817), SNil{}}}, STip{}, SNode{7831, SCon{Char.from_u32(84), SCon{Char.from_u32(776), SNil{}}}, STip{}, STip{}}}, SNode{7833, SCon{Char.from_u32(89), SCon{Char.from_u32(778), SNil{}}}, STip{}, SNode{7834, SCon{Char.from_u32(65), SCon{Char.from_u32(702), SNil{}}}, STip{}, STip{}}}}}

def up_special_148() -> SM:
  SNode{8066, SCon{Char.from_u32(7946), SCon{Char.from_u32(921), SNil{}}}, SNode{8022, SCon{Char.from_u32(933), SCon{Char.from_u32(787), SCon{Char.from_u32(834), SNil{}}}}, SNode{8018, SCon{Char.from_u32(933), SCon{Char.from_u32(787), SCon{Char.from_u32(768), SNil{}}}}, STip{}, SNode{8020, SCon{Char.from_u32(933), SCon{Char.from_u32(787), SCon{Char.from_u32(769), SNil{}}}}, STip{}, STip{}}}, SNode{8064, SCon{Char.from_u32(7944), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8065, SCon{Char.from_u32(7945), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}, SNode{8069, SCon{Char.from_u32(7949), SCon{Char.from_u32(921), SNil{}}}, SNode{8067, SCon{Char.from_u32(7947), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8068, SCon{Char.from_u32(7948), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8071, SCon{Char.from_u32(7951), SCon{Char.from_u32(921), SNil{}}}, SNode{8070, SCon{Char.from_u32(7950), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}, SNode{8072, SCon{Char.from_u32(7944), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}}

def up_special_149() -> SM:
  SNode{8079, SCon{Char.from_u32(7951), SCon{Char.from_u32(921), SNil{}}}, SNode{8076, SCon{Char.from_u32(7948), SCon{Char.from_u32(921), SNil{}}}, SNode{8074, SCon{Char.from_u32(7946), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8075, SCon{Char.from_u32(7947), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8077, SCon{Char.from_u32(7949), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8078, SCon{Char.from_u32(7950), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}, SNode{8082, SCon{Char.from_u32(7978), SCon{Char.from_u32(921), SNil{}}}, SNode{8080, SCon{Char.from_u32(7976), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8081, SCon{Char.from_u32(7977), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8084, SCon{Char.from_u32(7980), SCon{Char.from_u32(921), SNil{}}}, SNode{8083, SCon{Char.from_u32(7979), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}, SNode{8085, SCon{Char.from_u32(7981), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}}

def up_special_150() -> SM:
  SNode{8092, SCon{Char.from_u32(7980), SCon{Char.from_u32(921), SNil{}}}, SNode{8089, SCon{Char.from_u32(7977), SCon{Char.from_u32(921), SNil{}}}, SNode{8087, SCon{Char.from_u32(7983), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8088, SCon{Char.from_u32(7976), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8090, SCon{Char.from_u32(7978), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8091, SCon{Char.from_u32(7979), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}, SNode{8095, SCon{Char.from_u32(7983), SCon{Char.from_u32(921), SNil{}}}, SNode{8093, SCon{Char.from_u32(7981), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8094, SCon{Char.from_u32(7982), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8097, SCon{Char.from_u32(8041), SCon{Char.from_u32(921), SNil{}}}, SNode{8096, SCon{Char.from_u32(8040), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}, SNode{8098, SCon{Char.from_u32(8042), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}}

def up_special_151() -> SM:
  SNode{8105, SCon{Char.from_u32(8041), SCon{Char.from_u32(921), SNil{}}}, SNode{8102, SCon{Char.from_u32(8046), SCon{Char.from_u32(921), SNil{}}}, SNode{8100, SCon{Char.from_u32(8044), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8101, SCon{Char.from_u32(8045), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8103, SCon{Char.from_u32(8047), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8104, SCon{Char.from_u32(8040), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}, SNode{8108, SCon{Char.from_u32(8044), SCon{Char.from_u32(921), SNil{}}}, SNode{8106, SCon{Char.from_u32(8042), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8107, SCon{Char.from_u32(8043), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8110, SCon{Char.from_u32(8046), SCon{Char.from_u32(921), SNil{}}}, SNode{8109, SCon{Char.from_u32(8045), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}, SNode{8111, SCon{Char.from_u32(8047), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}}

def up_special_152() -> SM:
  SNode{8130, SCon{Char.from_u32(8138), SCon{Char.from_u32(921), SNil{}}}, SNode{8118, SCon{Char.from_u32(913), SCon{Char.from_u32(834), SNil{}}}, SNode{8115, SCon{Char.from_u32(913), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8116, SCon{Char.from_u32(902), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8119, SCon{Char.from_u32(913), SCon{Char.from_u32(834), SCon{Char.from_u32(921), SNil{}}}}, STip{}, SNode{8124, SCon{Char.from_u32(913), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}}, SNode{8134, SCon{Char.from_u32(919), SCon{Char.from_u32(834), SNil{}}}, SNode{8131, SCon{Char.from_u32(919), SCon{Char.from_u32(921), SNil{}}}, STip{}, SNode{8132, SCon{Char.from_u32(905), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8140, SCon{Char.from_u32(919), SCon{Char.from_u32(921), SNil{}}}, SNode{8135, SCon{Char.from_u32(919), SCon{Char.from_u32(834), SCon{Char.from_u32(921), SNil{}}}}, STip{}, STip{}}, SNode{8146, SCon{Char.from_u32(921), SCon{Char.from_u32(776), SCon{Char.from_u32(768), SNil{}}}}, STip{}, STip{}}}}}

def up_special_153() -> SM:
  SNode{8166, SCon{Char.from_u32(933), SCon{Char.from_u32(834), SNil{}}}, SNode{8162, SCon{Char.from_u32(933), SCon{Char.from_u32(776), SCon{Char.from_u32(768), SNil{}}}}, SNode{8150, SCon{Char.from_u32(921), SCon{Char.from_u32(834), SNil{}}}, STip{}, SNode{8151, SCon{Char.from_u32(921), SCon{Char.from_u32(776), SCon{Char.from_u32(834), SNil{}}}}, STip{}, STip{}}}, SNode{8163, SCon{Char.from_u32(933), SCon{Char.from_u32(776), SCon{Char.from_u32(769), SNil{}}}}, STip{}, SNode{8164, SCon{Char.from_u32(929), SCon{Char.from_u32(787), SNil{}}}, STip{}, STip{}}}}, SNode{8179, SCon{Char.from_u32(937), SCon{Char.from_u32(921), SNil{}}}, SNode{8167, SCon{Char.from_u32(933), SCon{Char.from_u32(776), SCon{Char.from_u32(834), SNil{}}}}, STip{}, SNode{8178, SCon{Char.from_u32(8186), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}}, SNode{8182, SCon{Char.from_u32(937), SCon{Char.from_u32(834), SNil{}}}, SNode{8180, SCon{Char.from_u32(911), SCon{Char.from_u32(921), SNil{}}}, STip{}, STip{}}, SNode{8183, SCon{Char.from_u32(937), SCon{Char.from_u32(834), SCon{Char.from_u32(921), SNil{}}}}, STip{}, STip{}}}}}

def up_special_154() -> SM:
  SNode{64261, SCon{Char.from_u32(83), SCon{Char.from_u32(84), SNil{}}}, SNode{64258, SCon{Char.from_u32(70), SCon{Char.from_u32(76), SNil{}}}, SNode{64256, SCon{Char.from_u32(70), SCon{Char.from_u32(70), SNil{}}}, STip{}, SNode{64257, SCon{Char.from_u32(70), SCon{Char.from_u32(73), SNil{}}}, STip{}, STip{}}}, SNode{64259, SCon{Char.from_u32(70), SCon{Char.from_u32(70), SCon{Char.from_u32(73), SNil{}}}}, STip{}, SNode{64260, SCon{Char.from_u32(70), SCon{Char.from_u32(70), SCon{Char.from_u32(76), SNil{}}}}, STip{}, STip{}}}}, SNode{64276, SCon{Char.from_u32(1348), SCon{Char.from_u32(1333), SNil{}}}, SNode{64262, SCon{Char.from_u32(83), SCon{Char.from_u32(84), SNil{}}}, STip{}, SNode{64275, SCon{Char.from_u32(1348), SCon{Char.from_u32(1350), SNil{}}}, STip{}, STip{}}}, SNode{64278, SCon{Char.from_u32(1358), SCon{Char.from_u32(1350), SNil{}}}, SNode{64277, SCon{Char.from_u32(1348), SCon{Char.from_u32(1339), SNil{}}}, STip{}, STip{}}, SNode{64279, SCon{Char.from_u32(1348), SCon{Char.from_u32(1341), SNil{}}}, STip{}, STip{}}}}}

def up_special() -> SM:
  SNode{8099, SCon{Char.from_u32(8043), SCon{Char.from_u32(921), SNil{}}}, SNode{8073, SCon{Char.from_u32(7945), SCon{Char.from_u32(921), SNil{}}}, SNode{8016, SCon{Char.from_u32(933), SCon{Char.from_u32(787), SNil{}}}, up_special_147(), up_special_148()}, SNode{8086, SCon{Char.from_u32(7982), SCon{Char.from_u32(921), SNil{}}}, up_special_149(), up_special_150()}}, SNode{8147, SCon{Char.from_u32(921), SCon{Char.from_u32(776), SCon{Char.from_u32(769), SNil{}}}}, SNode{8114, SCon{Char.from_u32(8122), SCon{Char.from_u32(921), SNil{}}}, up_special_151(), up_special_152()}, SNode{8188, SCon{Char.from_u32(937), SCon{Char.from_u32(921), SNil{}}}, up_special_153(), up_special_154()}}}

def lo_special() -> SM:
  SNode{304, SCon{Char.from_u32(105), SCon{Char.from_u32(775), SNil{}}}, STip{}, STip{}}

# ---- (ucase.bend.in: the lookups and the walks, appended to the tables) ----------------

# c is a member of a run: step 1 any, step 2 every other one from lo
def on_step(+c: U32, +lo: U32, +step: U32) -> Bool:
  U32.is_eq(step, 1) || U32.is_eq(U32.and(c, 1), U32.and(lo, 1))

# c mapped by its run, c itself when none (fuel: deeper than any tree; the
# subtree is picked, not the call, so one path is walked)
def cm_get(fuel: Nat, t: CM, +c: U32) -> U32:
  match fuel:
    case 0n:
      c
    case 1n+f:
      match t:
        case CTip{}:
          c
        case CNode{+lo, +hi, +step, +neg, +d, l, r}:
          +inside = (c >= lo : U32) && (c <= hi : U32)
          +m = Bool.pick(U32, inside && on_step(c, lo, step), Bool.pick(U32, neg, (c - d : U32), (c + d : U32)), c)
          Bool.pick(U32, inside, m, cm_get(f, Bool.pick(CM, (c < lo : U32), l, r), c))

# c's special (several code points), "" when it has none
def sm_get(fuel: Nat, t: SM, +c: U32) -> String:
  match fuel:
    case 0n:
      ""
    case 1n+f:
      match t:
        case STip{}:
          ""
        case SNode{+k, s, l, r}:
          Bool.pick(String, U32.is_eq(c, k), s, sm_get(f, Bool.pick(SM, (c < k : U32), l, r), c))

# one code point beyond ASCII mapped, before the rest
def map_wide(+k: U32, +rest: String, +t: CM, +sp: SM) -> String:
  +many = sm_get(64n, sp, k)
  Bool.pick(String, String.is_empty(many), SCon{Char.from_u32(cm_get(64n, t, k)), rest}, many ++ rest)

# (ASCII by Base's Char, without a lookup; the match keeps the lookup out
# of an ASCII character's way)
def up_one(ascii: Bool, +c: Char, +rest: String, +t: CM, +sp: SM) -> String:
  match ascii:
    case True{}:
      SCon{Char.to_upper(c), rest}
    case False{}:
      map_wide(Char.to_u32(c), rest, t, sp)

def low_one(ascii: Bool, +c: Char, +rest: String, +t: CM, +sp: SM) -> String:
  match ascii:
    case True{}:
      SCon{Char.to_lower(c), rest}
    case False{}:
      map_wide(Char.to_u32(c), rest, t, sp)

def upper_go(s: String, +t: CM, +sp: SM) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{+c, t2}:
      up_one((Char.to_u32(c) < 128 : U32), c, upper_go(t2, t, sp), t, sp)

def lower_go(s: String, +t: CM, +sp: SM) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{+c, t2}:
      low_one((Char.to_u32(c) < 128 : U32), c, lower_go(t2, t, sp), t, sp)

# String.prototype.toUpperCase, as V8's
def to_upper(+s: String) -> String:
  upper_go(s, up_runs(), up_special())

# ---- the final sigma ----------------------------------------------------------------------------
# Σ (U+03A3) lowers to ς (U+03C2) after a cased letter and not before one,
# case-ignorable characters skipped both ways (Unicode's Final_Sigma, as V8
# does it: "ΟΔΟΣ" -> "οδος", "ΆΣ" -> "άς"). Only a string with a Σ
# walks the two properties.
def has_sigma(s: String) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{+c, t}:
      U32.is_eq(Char.to_u32(c), 931) || has_sigma(t)

def head_ign(s: String, +ign: Up.UP) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{+c, t}:
      Up.member(ign, Char.to_u32(c))

# a cased letter next, past the case-ignorable ones (h: s's head is one)
def cased_next(s: String, h: Bool, +cased: Up.UP, +ign: Up.UP) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{+c, +t}:
      match h:
        case True{}:
          cased_next(t, head_ign(t, ign), cased, ign)
        case False{}:
          Up.member(cased, Char.to_u32(c))

def sigma_final(sigma: Bool, +prev: Bool, +t: String, +cased: Up.UP, +ign: Up.UP) -> Bool:
  match sigma:
    case False{}:
      False{}
    case True{}:
      prev && Bool.not(cased_next(t, head_ign(t, ign), cased, ign))

# prev: the last character that is not case-ignorable was cased
def lower_sig(s: String, +prev: Bool, +t: CM, +sp: SM, +cased: Up.UP, +ign: Up.UP) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{+c, +t2}:
      +k = Char.to_u32(c)
      +prev2 = Bool.pick(Bool, Up.member(ign, k), prev, Up.member(cased, k))
      +rest = lower_sig(t2, prev2, t, sp, cased, ign)
      Bool.pick(String, sigma_final(U32.is_eq(k, 931), prev, t2, cased, ign), SCon{Char.from_u32(962), rest}, low_one((k < 128 : U32), c, rest, t, sp))

def lower_pick(sigma: Bool, +s: String) -> String:
  match sigma:
    case False{}:
      lower_go(s, lo_runs(), lo_special())
    case True{}:
      lower_sig(s, False{}, lo_runs(), lo_special(), Up.prop_of(63n, False{}, False{}), Up.prop_of(64n, False{}, False{}))

# String.prototype.toLowerCase, as V8's
def to_lower(+s: String) -> String:
  lower_pick(has_sigma(s), s)

# ---- a regular expression under i (ECMA-262 Canonicalize, without u) ---------------------------
# c beyond ASCII as its simple uppercase (one code point; a special maps to
# several and leaves c as it is), never one that crosses into ASCII (ſ and
# the Kelvin sign stay themselves, as the spec says)
def canon_wide(+c: U32) -> U32:
  +m = cm_get(64n, up_runs(), c)
  Bool.pick(U32, (m < 128 : U32), c, m)

# c beyond ASCII as its simple lowercase, the same way (a range's other case)
def lower_wide(+c: U32) -> U32:
  +m = cm_get(64n, lo_runs(), c)
  Bool.pick(U32, (m < 128 : U32), c, m)

# ---- text-transform: capitalize (CSS Text 3, 2.1; as Chrome 151 reads it) -----------------------
# The first letter of each word in its simple titlecase: one code point (ß
# and ﬁ stay, ǆ is ǅ; Georgian Mkhedruli has no titlecase of its own). A
# word is letters, marks, digits and the underscore, an apostrophe inside
# one keeping it ("don't", "o'neil"); anything else ends it ("hello-world"
# -> "Hello-World", "x.y" -> "X.Y", "1st" and "3d" stay).
def title_simple(ascii: Bool, +c: U32) -> U32:
  match ascii:
    case True{}:
      Bool.pick(U32, (c >= 97 : U32) && (c <= 122 : U32), (c - 32 : U32), c)
    case False{}:
      cm_get(64n, up_runs(), c)

def title_of(+c: U32) -> U32:
  +dz = Bool.pick(U32, (c >= 452 : U32) && (c <= 454 : U32), 453, Bool.pick(U32, (c >= 455 : U32) && (c <= 457 : U32), 456,
    Bool.pick(U32, (c >= 458 : U32) && (c <= 460 : U32), 459, Bool.pick(U32, (c >= 497 : U32) && (c <= 499 : U32), 498, 0))))
  +georgian = ((c >= 4304 : U32) && (c <= 4346 : U32)) || ((c >= 4349 : U32) && (c <= 4351 : U32))
  Bool.pick(U32, Bool.not(U32.is_zero(dz)), dz, Bool.pick(U32, georgian, c, title_simple((c < 128 : U32), c)))

def letter_at(ascii: Bool, +c: U32, +l: Up.UP) -> Bool:
  match ascii:
    case True{}:
      ((c >= 65 : U32) && (c <= 90 : U32)) || ((c >= 97 : U32) && (c <= 122 : U32))
    case False{}:
      Up.member(l, c)

def wordish_at(ascii: Bool, +c: U32, +m: Up.UP, +n: Up.UP) -> Bool:
  match ascii:
    case True{}:
      ((c >= 48 : U32) && (c <= 57 : U32)) || U32.is_eq(c, 95)
    case False{}:
      Up.member(m, c) || Up.member(n, c)

# inword: the character before is in a word
def cap_go(s: String, +inword: Bool, +l: Up.UP, +m: Up.UP, +n: Up.UP) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{+c, t}:
      +k = Char.to_u32(c)
      +a = (k < 128 : U32)
      +letter = letter_at(a, k, l)
      +wc = letter || wordish_at(a, k, m, n)
      +apos = (U32.is_eq(k, 39) || U32.is_eq(k, 8217)) && inword
      +out = Bool.pick(Char, letter && Bool.not(inword), Char.from_u32(title_of(k)), c)
      SCon{out, cap_go(t, wc || apos, l, m, n)}

def capitalize(+s: String) -> String:
  cap_go(s, False{}, Up.prop_of(1n, False{}, False{}), Up.prop_of(8n, False{}, False{}), Up.prop_of(12n, False{}, False{}))
