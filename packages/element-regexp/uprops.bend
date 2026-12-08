import Base

# Generated (gen_uprops.mjs) from V8's own \p{...} (Node 22.17.0, V8 12.4.254.21-node.26,
# ICU 77.1, Unicode 16.0): do not edit. 93 properties, 381 spellings,
# 15640 ranges. id_of names a property (0: not listed, refused by the engine),
# prop_of builds its member test, member looks a code point up.

type RT is Data:
  RTip{}
  RNode{lo: U32, hi: U32, l: RT, r: RT}

# A property as a class member: c is in it when (c in t) differs from inv
# and c is not in rm, or c is in add (add and rm: what case folding changes).
type UP is Data:
  UP{t: RT, inv: Bool, add: RT, rm: RT}

# c is in t (fuel: deeper than any tree here; the subtree is picked, not
# the call, so one path is walked)
def has(fuel: Nat, t: RT, +c: U32) -> Bool:
  match fuel:
    case 0n:
      False{}
    case 1n+f:
      match t:
        case RTip{}:
          False{}
        case RNode{+lo, +hi, l, r}:
          +inside = (c >= lo : U32) && (c <= hi : U32)
          +left = (c < lo : U32)
          inside || has(f, Bool.pick(RT, left, l, r), c)

def differs(a: Bool, +b: Bool) -> Bool:
  match a:
    case True{}:
      Bool.not(b)
    case False{}:
      b

def member(p: UP, +c: U32) -> Bool:
  match p:
    case UP{t, inv, add, rm}:
      +in_t = has(64n, t, c)
      (differs(in_t, inv) && Bool.not(has(64n, rm, c))) || has(64n, add, c)

# \p{L}: 677 ranges
def t1_1() -> RT:
  RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RNode{181, 181, RTip{}, RTip{}}}}

def t1_2() -> RT:
  RNode{216, 246, RNode{192, 214, RTip{}, RTip{}}, RNode{248, 705, RTip{}, RNode{710, 721, RTip{}, RTip{}}}}

def t1_3() -> RT:
  RNode{750, 750, RNode{748, 748, RTip{}, RTip{}}, RNode{880, 884, RTip{}, RNode{886, 887, RTip{}, RTip{}}}}

def t1_4() -> RT:
  RNode{904, 906, RNode{895, 895, RTip{}, RNode{902, 902, RTip{}, RTip{}}}, RNode{908, 908, RTip{}, RNode{910, 929, RTip{}, RTip{}}}}

def t1_5() -> RT:
  RNode{1162, 1327, RNode{1015, 1153, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, RNode{1369, 1369, RTip{}, RTip{}}}}

def t1_6() -> RT:
  RNode{1519, 1522, RNode{1488, 1514, RTip{}, RTip{}}, RNode{1568, 1610, RTip{}, RNode{1646, 1647, RTip{}, RTip{}}}}

def t1_7() -> RT:
  RNode{1765, 1766, RNode{1749, 1749, RTip{}, RTip{}}, RNode{1774, 1775, RTip{}, RNode{1786, 1788, RTip{}, RTip{}}}}

def t1_8() -> RT:
  RNode{1869, 1957, RNode{1808, 1808, RTip{}, RNode{1810, 1839, RTip{}, RTip{}}}, RNode{1969, 1969, RTip{}, RNode{1994, 2026, RTip{}, RTip{}}}}

def t1_9() -> RT:
  RNode{2048, 2069, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2074, 2074, RTip{}, RNode{2084, 2084, RTip{}, RTip{}}}}

def t1_10() -> RT:
  RNode{2144, 2154, RNode{2112, 2136, RTip{}, RTip{}}, RNode{2160, 2183, RTip{}, RNode{2185, 2190, RTip{}, RTip{}}}}

def t1_11() -> RT:
  RNode{2365, 2365, RNode{2308, 2361, RTip{}, RTip{}}, RNode{2384, 2384, RTip{}, RNode{2392, 2401, RTip{}, RTip{}}}}

def t1_12() -> RT:
  RNode{2451, 2472, RNode{2437, 2444, RTip{}, RNode{2447, 2448, RTip{}, RTip{}}}, RNode{2474, 2480, RTip{}, RNode{2482, 2482, RTip{}, RTip{}}}}

def t1_13() -> RT:
  RNode{2510, 2510, RNode{2493, 2493, RTip{}, RTip{}}, RNode{2524, 2525, RTip{}, RNode{2527, 2529, RTip{}, RTip{}}}}

def t1_14() -> RT:
  RNode{2565, 2570, RNode{2556, 2556, RTip{}, RTip{}}, RNode{2575, 2576, RTip{}, RNode{2579, 2600, RTip{}, RTip{}}}}

def t1_15() -> RT:
  RNode{2613, 2614, RNode{2610, 2611, RTip{}, RTip{}}, RNode{2616, 2617, RTip{}, RNode{2649, 2652, RTip{}, RTip{}}}}

def t1_16() -> RT:
  RNode{2703, 2705, RNode{2674, 2676, RTip{}, RNode{2693, 2701, RTip{}, RTip{}}}, RNode{2707, 2728, RTip{}, RNode{2730, 2736, RTip{}, RTip{}}}}

def t1_0() -> RT:
  RNode{2036, 2037, RNode{931, 1013, RNode{736, 740, RNode{186, 186, t1_1(), t1_2()}, RNode{890, 893, t1_3(), t1_4()}}, RNode{1649, 1747, RNode{1376, 1416, t1_5(), t1_6()}, RNode{1791, 1791, t1_7(), t1_8()}}}, RNode{2486, 2489, RNode{2208, 2249, RNode{2088, 2088, t1_9(), t1_10()}, RNode{2417, 2432, t1_11(), t1_12()}}, RNode{2602, 2608, RNode{2544, 2545, t1_13(), t1_14()}, RNode{2654, 2654, t1_15(), t1_16()}}}}

def t1_18() -> RT:
  RNode{2749, 2749, RNode{2741, 2745, RTip{}, RTip{}}, RNode{2768, 2768, RTip{}, RNode{2784, 2785, RTip{}, RTip{}}}}

def t1_19() -> RT:
  RNode{2831, 2832, RNode{2821, 2828, RTip{}, RTip{}}, RNode{2835, 2856, RTip{}, RNode{2858, 2864, RTip{}, RTip{}}}}

def t1_20() -> RT:
  RNode{2877, 2877, RNode{2869, 2873, RTip{}, RTip{}}, RNode{2908, 2909, RTip{}, RNode{2911, 2913, RTip{}, RTip{}}}}

def t1_21() -> RT:
  RNode{2958, 2960, RNode{2947, 2947, RTip{}, RNode{2949, 2954, RTip{}, RTip{}}}, RNode{2962, 2965, RTip{}, RNode{2969, 2970, RTip{}, RTip{}}}}

def t1_22() -> RT:
  RNode{2979, 2980, RNode{2974, 2975, RTip{}, RTip{}}, RNode{2984, 2986, RTip{}, RNode{2990, 3001, RTip{}, RTip{}}}}

def t1_23() -> RT:
  RNode{3086, 3088, RNode{3077, 3084, RTip{}, RTip{}}, RNode{3090, 3112, RTip{}, RNode{3114, 3129, RTip{}, RTip{}}}}

def t1_24() -> RT:
  RNode{3165, 3165, RNode{3160, 3162, RTip{}, RTip{}}, RNode{3168, 3169, RTip{}, RNode{3200, 3200, RTip{}, RTip{}}}}

def t1_25() -> RT:
  RNode{3242, 3251, RNode{3214, 3216, RTip{}, RNode{3218, 3240, RTip{}, RTip{}}}, RNode{3253, 3257, RTip{}, RNode{3261, 3261, RTip{}, RTip{}}}}

def t1_26() -> RT:
  RNode{3313, 3314, RNode{3296, 3297, RTip{}, RTip{}}, RNode{3332, 3340, RTip{}, RNode{3342, 3344, RTip{}, RTip{}}}}

def t1_27() -> RT:
  RNode{3406, 3406, RNode{3389, 3389, RTip{}, RTip{}}, RNode{3412, 3414, RTip{}, RNode{3423, 3425, RTip{}, RTip{}}}}

def t1_28() -> RT:
  RNode{3482, 3505, RNode{3461, 3478, RTip{}, RTip{}}, RNode{3507, 3515, RTip{}, RNode{3517, 3517, RTip{}, RTip{}}}}

def t1_29() -> RT:
  RNode{3648, 3654, RNode{3585, 3632, RTip{}, RNode{3634, 3635, RTip{}, RTip{}}}, RNode{3713, 3714, RTip{}, RNode{3716, 3716, RTip{}, RTip{}}}}

def t1_30() -> RT:
  RNode{3749, 3749, RNode{3724, 3747, RTip{}, RTip{}}, RNode{3751, 3760, RTip{}, RNode{3762, 3763, RTip{}, RTip{}}}}

def t1_31() -> RT:
  RNode{3804, 3807, RNode{3776, 3780, RTip{}, RNode{3782, 3782, RTip{}, RTip{}}}, RNode{3840, 3840, RTip{}, RNode{3904, 3911, RTip{}, RTip{}}}}

def t1_32() -> RT:
  RNode{4096, 4138, RNode{3976, 3980, RTip{}, RTip{}}, RNode{4159, 4159, RTip{}, RNode{4176, 4181, RTip{}, RTip{}}}}

def t1_33() -> RT:
  RNode{4206, 4208, RNode{4193, 4193, RTip{}, RNode{4197, 4198, RTip{}, RTip{}}}, RNode{4213, 4225, RTip{}, RNode{4238, 4238, RTip{}, RTip{}}}}

def t1_17() -> RT:
  RNode{3293, 3294, RNode{2972, 2972, RNode{2866, 2867, RNode{2809, 2809, t1_18(), t1_19()}, RNode{2929, 2929, t1_20(), t1_21()}}, RNode{3133, 3133, RNode{3024, 3024, t1_22(), t1_23()}, RNode{3205, 3212, t1_24(), t1_25()}}}, RNode{3718, 3722, RNode{3450, 3455, RNode{3346, 3386, t1_26(), t1_27()}, RNode{3520, 3526, t1_28(), t1_29()}}, RNode{3913, 3948, RNode{3773, 3773, t1_30(), t1_31()}, RNode{4186, 4189, t1_32(), t1_33()}}}}

def t1_35() -> RT:
  RNode{4301, 4301, RNode{4295, 4295, RTip{}, RTip{}}, RNode{4304, 4346, RTip{}, RNode{4348, 4680, RTip{}, RTip{}}}}

def t1_36() -> RT:
  RNode{4696, 4696, RNode{4688, 4694, RTip{}, RTip{}}, RNode{4698, 4701, RTip{}, RNode{4704, 4744, RTip{}, RTip{}}}}

def t1_37() -> RT:
  RNode{4786, 4789, RNode{4752, 4784, RTip{}, RTip{}}, RNode{4792, 4798, RTip{}, RNode{4800, 4800, RTip{}, RTip{}}}}

def t1_38() -> RT:
  RNode{4882, 4885, RNode{4808, 4822, RTip{}, RNode{4824, 4880, RTip{}, RTip{}}}, RNode{4888, 4954, RTip{}, RNode{4992, 5007, RTip{}, RTip{}}}}

def t1_39() -> RT:
  RNode{5121, 5740, RNode{5112, 5117, RTip{}, RTip{}}, RNode{5743, 5759, RTip{}, RNode{5761, 5786, RTip{}, RTip{}}}}

def t1_40() -> RT:
  RNode{5888, 5905, RNode{5873, 5880, RTip{}, RTip{}}, RNode{5919, 5937, RTip{}, RNode{5952, 5969, RTip{}, RTip{}}}}

def t1_41() -> RT:
  RNode{6016, 6067, RNode{5998, 6000, RTip{}, RTip{}}, RNode{6103, 6103, RTip{}, RNode{6108, 6108, RTip{}, RTip{}}}}

def t1_42() -> RT:
  RNode{6314, 6314, RNode{6272, 6276, RTip{}, RNode{6279, 6312, RTip{}, RTip{}}}, RNode{6320, 6389, RTip{}, RNode{6400, 6430, RTip{}, RTip{}}}}

def t1_43() -> RT:
  RNode{6528, 6571, RNode{6512, 6516, RTip{}, RTip{}}, RNode{6576, 6601, RTip{}, RNode{6656, 6678, RTip{}, RTip{}}}}

def t1_44() -> RT:
  RNode{6917, 6963, RNode{6823, 6823, RTip{}, RTip{}}, RNode{6981, 6988, RTip{}, RNode{7043, 7072, RTip{}, RTip{}}}}

def t1_45() -> RT:
  RNode{7168, 7203, RNode{7098, 7141, RTip{}, RTip{}}, RNode{7245, 7247, RTip{}, RNode{7258, 7293, RTip{}, RTip{}}}}

def t1_46() -> RT:
  RNode{7401, 7404, RNode{7312, 7354, RTip{}, RNode{7357, 7359, RTip{}, RTip{}}}, RNode{7406, 7411, RTip{}, RNode{7413, 7414, RTip{}, RTip{}}}}

def t1_47() -> RT:
  RNode{7680, 7957, RNode{7424, 7615, RTip{}, RTip{}}, RNode{7960, 7965, RTip{}, RNode{7968, 8005, RTip{}, RTip{}}}}

def t1_48() -> RT:
  RNode{8027, 8027, RNode{8016, 8023, RTip{}, RNode{8025, 8025, RTip{}, RTip{}}}, RNode{8029, 8029, RTip{}, RNode{8031, 8061, RTip{}, RTip{}}}}

def t1_49() -> RT:
  RNode{8126, 8126, RNode{8118, 8124, RTip{}, RTip{}}, RNode{8130, 8132, RTip{}, RNode{8134, 8140, RTip{}, RTip{}}}}

def t1_50() -> RT:
  RNode{8178, 8180, RNode{8150, 8155, RTip{}, RNode{8160, 8172, RTip{}, RTip{}}}, RNode{8182, 8188, RTip{}, RNode{8305, 8305, RTip{}, RTip{}}}}

def t1_34() -> RT:
  RNode{6480, 6509, RNode{5024, 5109, RNode{4746, 4749, RNode{4682, 4685, t1_35(), t1_36()}, RNode{4802, 4805, t1_37(), t1_38()}}, RNode{5984, 5996, RNode{5792, 5866, t1_39(), t1_40()}, RNode{6176, 6264, t1_41(), t1_42()}}}, RNode{7418, 7418, RNode{7086, 7087, RNode{6688, 6740, t1_43(), t1_44()}, RNode{7296, 7306, t1_45(), t1_46()}}, RNode{8064, 8116, RNode{8008, 8013, t1_47(), t1_48()}, RNode{8144, 8147, t1_49(), t1_50()}}}}

def t1_52() -> RT:
  RNode{8450, 8450, RNode{8336, 8348, RTip{}, RTip{}}, RNode{8455, 8455, RTip{}, RNode{8458, 8467, RTip{}, RTip{}}}}

def t1_53() -> RT:
  RNode{8484, 8484, RNode{8473, 8477, RTip{}, RTip{}}, RNode{8486, 8486, RTip{}, RNode{8488, 8488, RTip{}, RTip{}}}}

def t1_54() -> RT:
  RNode{8508, 8511, RNode{8495, 8505, RTip{}, RTip{}}, RNode{8517, 8521, RTip{}, RNode{8526, 8526, RTip{}, RTip{}}}}

def t1_55() -> RT:
  RNode{11506, 11507, RNode{11264, 11492, RTip{}, RNode{11499, 11502, RTip{}, RTip{}}}, RNode{11520, 11557, RTip{}, RNode{11559, 11559, RTip{}, RTip{}}}}

def t1_56() -> RT:
  RNode{11631, 11631, RNode{11568, 11623, RTip{}, RTip{}}, RNode{11648, 11670, RTip{}, RNode{11680, 11686, RTip{}, RTip{}}}}

def t1_57() -> RT:
  RNode{11704, 11710, RNode{11696, 11702, RTip{}, RTip{}}, RNode{11712, 11718, RTip{}, RNode{11720, 11726, RTip{}, RTip{}}}}

def t1_58() -> RT:
  RNode{11823, 11823, RNode{11736, 11742, RTip{}, RTip{}}, RNode{12293, 12294, RTip{}, RNode{12337, 12341, RTip{}, RTip{}}}}

def t1_59() -> RT:
  RNode{12449, 12538, RNode{12353, 12438, RTip{}, RNode{12445, 12447, RTip{}, RTip{}}}, RNode{12540, 12543, RTip{}, RNode{12549, 12591, RTip{}, RTip{}}}}

def t1_60() -> RT:
  RNode{12784, 12799, RNode{12704, 12735, RTip{}, RTip{}}, RNode{13312, 19903, RTip{}, RNode{19968, 42124, RTip{}, RTip{}}}}

def t1_61() -> RT:
  RNode{42512, 42527, RNode{42240, 42508, RTip{}, RTip{}}, RNode{42538, 42539, RTip{}, RNode{42560, 42606, RTip{}, RTip{}}}}

def t1_62() -> RT:
  RNode{42775, 42783, RNode{42656, 42725, RTip{}, RTip{}}, RNode{42786, 42888, RTip{}, RNode{42891, 42957, RTip{}, RTip{}}}}

def t1_63() -> RT:
  RNode{42994, 43009, RNode{42963, 42963, RTip{}, RNode{42965, 42972, RTip{}, RTip{}}}, RNode{43011, 43013, RTip{}, RNode{43015, 43018, RTip{}, RTip{}}}}

def t1_64() -> RT:
  RNode{43138, 43187, RNode{43072, 43123, RTip{}, RTip{}}, RNode{43250, 43255, RTip{}, RNode{43259, 43259, RTip{}, RTip{}}}}

def t1_65() -> RT:
  RNode{43360, 43388, RNode{43274, 43301, RTip{}, RNode{43312, 43334, RTip{}, RTip{}}}, RNode{43396, 43442, RTip{}, RNode{43471, 43471, RTip{}, RTip{}}}}

def t1_66() -> RT:
  RNode{43514, 43518, RNode{43494, 43503, RTip{}, RTip{}}, RNode{43520, 43560, RTip{}, RNode{43584, 43586, RTip{}, RTip{}}}}

def t1_67() -> RT:
  RNode{43646, 43695, RNode{43616, 43638, RTip{}, RNode{43642, 43642, RTip{}, RTip{}}}, RNode{43697, 43697, RTip{}, RNode{43701, 43702, RTip{}, RTip{}}}}

def t1_51() -> RT:
  RNode{12593, 12686, RNode{11565, 11565, RNode{8490, 8493, RNode{8469, 8469, t1_52(), t1_53()}, RNode{8579, 8580, t1_54(), t1_55()}}, RNode{11728, 11734, RNode{11688, 11694, t1_56(), t1_57()}, RNode{12347, 12348, t1_58(), t1_59()}}}, RNode{43020, 43042, RNode{42623, 42653, RNode{42192, 42237, t1_60(), t1_61()}, RNode{42960, 42961, t1_62(), t1_63()}}, RNode{43488, 43492, RNode{43261, 43262, t1_64(), t1_65()}, RNode{43588, 43595, t1_66(), t1_67()}}}}

def t1_69() -> RT:
  RNode{43714, 43714, RNode{43712, 43712, RTip{}, RTip{}}, RNode{43739, 43741, RTip{}, RNode{43744, 43754, RTip{}, RTip{}}}}

def t1_70() -> RT:
  RNode{43785, 43790, RNode{43777, 43782, RTip{}, RTip{}}, RNode{43793, 43798, RTip{}, RNode{43808, 43814, RTip{}, RTip{}}}}

def t1_71() -> RT:
  RNode{43868, 43881, RNode{43824, 43866, RTip{}, RTip{}}, RNode{43888, 44002, RTip{}, RNode{44032, 55203, RTip{}, RTip{}}}}

def t1_72() -> RT:
  RNode{64112, 64217, RNode{55243, 55291, RTip{}, RNode{63744, 64109, RTip{}, RTip{}}}, RNode{64256, 64262, RTip{}, RNode{64275, 64279, RTip{}, RTip{}}}}

def t1_73() -> RT:
  RNode{64298, 64310, RNode{64287, 64296, RTip{}, RTip{}}, RNode{64312, 64316, RTip{}, RNode{64318, 64318, RTip{}, RTip{}}}}

def t1_74() -> RT:
  RNode{64326, 64433, RNode{64323, 64324, RTip{}, RTip{}}, RNode{64467, 64829, RTip{}, RNode{64848, 64911, RTip{}, RTip{}}}}

def t1_75() -> RT:
  RNode{65136, 65140, RNode{65008, 65019, RTip{}, RTip{}}, RNode{65142, 65276, RTip{}, RNode{65313, 65338, RTip{}, RTip{}}}}

def t1_76() -> RT:
  RNode{65482, 65487, RNode{65382, 65470, RTip{}, RNode{65474, 65479, RTip{}, RTip{}}}, RNode{65490, 65495, RTip{}, RNode{65498, 65500, RTip{}, RTip{}}}}

def t1_77() -> RT:
  RNode{65576, 65594, RNode{65549, 65574, RTip{}, RTip{}}, RNode{65596, 65597, RTip{}, RNode{65599, 65613, RTip{}, RTip{}}}}

def t1_78() -> RT:
  RNode{66176, 66204, RNode{65664, 65786, RTip{}, RTip{}}, RNode{66208, 66256, RTip{}, RNode{66304, 66335, RTip{}, RTip{}}}}

def t1_79() -> RT:
  RNode{66384, 66421, RNode{66370, 66377, RTip{}, RTip{}}, RNode{66432, 66461, RTip{}, RNode{66464, 66499, RTip{}, RTip{}}}}

def t1_80() -> RT:
  RNode{66776, 66811, RNode{66560, 66717, RTip{}, RNode{66736, 66771, RTip{}, RTip{}}}, RNode{66816, 66855, RTip{}, RNode{66864, 66915, RTip{}, RTip{}}}}

def t1_81() -> RT:
  RNode{66956, 66962, RNode{66940, 66954, RTip{}, RTip{}}, RNode{66964, 66965, RTip{}, RNode{66967, 66977, RTip{}, RTip{}}}}

def t1_82() -> RT:
  RNode{67003, 67004, RNode{66995, 67001, RTip{}, RTip{}}, RNode{67008, 67059, RTip{}, RNode{67072, 67382, RTip{}, RTip{}}}}

def t1_83() -> RT:
  RNode{67456, 67461, RNode{67424, 67431, RTip{}, RTip{}}, RNode{67463, 67504, RTip{}, RNode{67506, 67514, RTip{}, RTip{}}}}

def t1_84() -> RT:
  RNode{67639, 67640, RNode{67592, 67592, RTip{}, RNode{67594, 67637, RTip{}, RTip{}}}, RNode{67644, 67644, RTip{}, RNode{67647, 67669, RTip{}, RTip{}}}}

def t1_68() -> RT:
  RNode{65536, 65547, RNode{64285, 64285, RNode{43816, 43822, RNode{43762, 43764, t1_69(), t1_70()}, RNode{55216, 55238, t1_71(), t1_72()}}, RNode{64914, 64967, RNode{64320, 64321, t1_73(), t1_74()}, RNode{65345, 65370, t1_75(), t1_76()}}}, RNode{66928, 66938, RNode{66349, 66368, RNode{65616, 65629, t1_77(), t1_78()}, RNode{66504, 66511, t1_79(), t1_80()}}, RNode{67392, 67413, RNode{66979, 66993, t1_81(), t1_82()}, RNode{67584, 67589, t1_83(), t1_84()}}}}

def t1_86() -> RT:
  RNode{67808, 67826, RNode{67712, 67742, RTip{}, RTip{}}, RNode{67828, 67829, RTip{}, RNode{67840, 67861, RTip{}, RTip{}}}}

def t1_87() -> RT:
  RNode{68030, 68031, RNode{67968, 68023, RTip{}, RTip{}}, RNode{68096, 68096, RTip{}, RNode{68112, 68115, RTip{}, RTip{}}}}

def t1_88() -> RT:
  RNode{68192, 68220, RNode{68121, 68149, RTip{}, RTip{}}, RNode{68224, 68252, RTip{}, RNode{68288, 68295, RTip{}, RTip{}}}}

def t1_89() -> RT:
  RNode{68448, 68466, RNode{68352, 68405, RTip{}, RNode{68416, 68437, RTip{}, RTip{}}}, RNode{68480, 68497, RTip{}, RNode{68608, 68680, RTip{}, RTip{}}}}

def t1_90() -> RT:
  RNode{68864, 68899, RNode{68800, 68850, RTip{}, RTip{}}, RNode{68938, 68965, RTip{}, RNode{68975, 68997, RTip{}, RTip{}}}}

def t1_91() -> RT:
  RNode{69314, 69316, RNode{69296, 69297, RTip{}, RTip{}}, RNode{69376, 69404, RTip{}, RNode{69415, 69415, RTip{}, RTip{}}}}

def t1_92() -> RT:
  RNode{69552, 69572, RNode{69488, 69505, RTip{}, RTip{}}, RNode{69600, 69622, RTip{}, RNode{69635, 69687, RTip{}, RTip{}}}}

def t1_93() -> RT:
  RNode{69840, 69864, RNode{69749, 69749, RTip{}, RNode{69763, 69807, RTip{}, RTip{}}}, RNode{69891, 69926, RTip{}, RNode{69956, 69956, RTip{}, RTip{}}}}

def t1_94() -> RT:
  RNode{70006, 70006, RNode{69968, 70002, RTip{}, RTip{}}, RNode{70019, 70066, RTip{}, RNode{70081, 70084, RTip{}, RTip{}}}}

def t1_95() -> RT:
  RNode{70144, 70161, RNode{70108, 70108, RTip{}, RTip{}}, RNode{70163, 70187, RTip{}, RNode{70207, 70208, RTip{}, RTip{}}}}

def t1_96() -> RT:
  RNode{70282, 70285, RNode{70280, 70280, RTip{}, RTip{}}, RNode{70287, 70301, RTip{}, RNode{70303, 70312, RTip{}, RTip{}}}}

def t1_97() -> RT:
  RNode{70419, 70440, RNode{70405, 70412, RTip{}, RNode{70415, 70416, RTip{}, RTip{}}}, RNode{70442, 70448, RTip{}, RNode{70450, 70451, RTip{}, RTip{}}}}

def t1_98() -> RT:
  RNode{70480, 70480, RNode{70461, 70461, RTip{}, RTip{}}, RNode{70493, 70497, RTip{}, RNode{70528, 70537, RTip{}, RTip{}}}}

def t1_99() -> RT:
  RNode{70583, 70583, RNode{70542, 70542, RTip{}, RNode{70544, 70581, RTip{}, RTip{}}}, RNode{70609, 70609, RTip{}, RNode{70611, 70611, RTip{}, RTip{}}}}

def t1_100() -> RT:
  RNode{70751, 70753, RNode{70727, 70730, RTip{}, RTip{}}, RNode{70784, 70831, RTip{}, RNode{70852, 70853, RTip{}, RTip{}}}}

def t1_101() -> RT:
  RNode{71168, 71215, RNode{71040, 71086, RTip{}, RNode{71128, 71131, RTip{}, RTip{}}}, RNode{71236, 71236, RTip{}, RNode{71296, 71338, RTip{}, RTip{}}}}

def t1_85() -> RT:
  RNode{69959, 69959, RNode{68736, 68786, RNode{68117, 68119, RNode{67872, 67897, t1_86(), t1_87()}, RNode{68297, 68324, t1_88(), t1_89()}}, RNode{69424, 69445, RNode{69248, 69289, t1_90(), t1_91()}, RNode{69745, 69746, t1_92(), t1_93()}}}, RNode{70453, 70457, RNode{70272, 70278, RNode{70106, 70106, t1_94(), t1_95()}, RNode{70320, 70366, t1_96(), t1_97()}}, RNode{70656, 70708, RNode{70539, 70539, t1_98(), t1_99()}, RNode{70855, 70855, t1_100(), t1_101()}}}}

def t1_103() -> RT:
  RNode{71488, 71494, RNode{71424, 71450, RTip{}, RTip{}}, RNode{71680, 71723, RTip{}, RNode{71840, 71903, RTip{}, RTip{}}}}

def t1_104() -> RT:
  RNode{71948, 71955, RNode{71945, 71945, RTip{}, RTip{}}, RNode{71957, 71958, RTip{}, RNode{71960, 71983, RTip{}, RTip{}}}}

def t1_105() -> RT:
  RNode{72096, 72103, RNode{72001, 72001, RTip{}, RTip{}}, RNode{72106, 72144, RTip{}, RNode{72161, 72161, RTip{}, RTip{}}}}

def t1_106() -> RT:
  RNode{72250, 72250, RNode{72192, 72192, RTip{}, RNode{72203, 72242, RTip{}, RTip{}}}, RNode{72272, 72272, RTip{}, RNode{72284, 72329, RTip{}, RTip{}}}}

def t1_107() -> RT:
  RNode{72640, 72672, RNode{72368, 72440, RTip{}, RTip{}}, RNode{72704, 72712, RTip{}, RNode{72714, 72750, RTip{}, RTip{}}}}

def t1_108() -> RT:
  RNode{72960, 72966, RNode{72818, 72847, RTip{}, RTip{}}, RNode{72968, 72969, RTip{}, RNode{72971, 73008, RTip{}, RTip{}}}}

def t1_109() -> RT:
  RNode{73063, 73064, RNode{73056, 73061, RTip{}, RTip{}}, RNode{73066, 73097, RTip{}, RNode{73112, 73112, RTip{}, RTip{}}}}

def t1_110() -> RT:
  RNode{73490, 73523, RNode{73474, 73474, RTip{}, RNode{73476, 73488, RTip{}, RTip{}}}, RNode{73648, 73648, RTip{}, RNode{73728, 74649, RTip{}, RTip{}}}}

def t1_111() -> RT:
  RNode{77824, 78895, RNode{77712, 77808, RTip{}, RTip{}}, RNode{78913, 78918, RTip{}, RNode{78944, 82938, RTip{}, RTip{}}}}

def t1_112() -> RT:
  RNode{92160, 92728, RNode{90368, 90397, RTip{}, RTip{}}, RNode{92736, 92766, RTip{}, RNode{92784, 92862, RTip{}, RTip{}}}}

def t1_113() -> RT:
  RNode{92992, 92995, RNode{92928, 92975, RTip{}, RTip{}}, RNode{93027, 93047, RTip{}, RNode{93053, 93071, RTip{}, RTip{}}}}

def t1_114() -> RT:
  RNode{94032, 94032, RNode{93760, 93823, RTip{}, RNode{93952, 94026, RTip{}, RTip{}}}, RNode{94099, 94111, RTip{}, RNode{94176, 94177, RTip{}, RTip{}}}}

def t1_115() -> RT:
  RNode{100352, 101589, RNode{94208, 100343, RTip{}, RTip{}}, RNode{101631, 101640, RTip{}, RNode{110576, 110579, RTip{}, RTip{}}}}

def t1_116() -> RT:
  RNode{110898, 110898, RNode{110589, 110590, RTip{}, RNode{110592, 110882, RTip{}, RTip{}}}, RNode{110928, 110930, RTip{}, RNode{110933, 110933, RTip{}, RTip{}}}}

def t1_117() -> RT:
  RNode{113664, 113770, RNode{110960, 111355, RTip{}, RTip{}}, RNode{113776, 113788, RTip{}, RNode{113792, 113800, RTip{}, RTip{}}}}

def t1_118() -> RT:
  RNode{119966, 119967, RNode{119808, 119892, RTip{}, RNode{119894, 119964, RTip{}, RTip{}}}, RNode{119970, 119970, RTip{}, RNode{119973, 119974, RTip{}, RTip{}}}}

def t1_102() -> RT:
  RNode{74880, 75075, RNode{72349, 72349, RNode{71999, 71999, RNode{71935, 71942, t1_103(), t1_104()}, RNode{72163, 72163, t1_105(), t1_106()}}, RNode{73030, 73030, RNode{72768, 72768, t1_107(), t1_108()}, RNode{73440, 73458, t1_109(), t1_110()}}}, RNode{94179, 94179, RNode{92880, 92909, RNode{82944, 83526, t1_111(), t1_112()}, RNode{93504, 93548, t1_113(), t1_114()}}, RNode{110948, 110951, RNode{110581, 110587, t1_115(), t1_116()}, RNode{113808, 113817, t1_117(), t1_118()}}}}

def t1_120() -> RT:
  RNode{119995, 119995, RNode{119982, 119993, RTip{}, RTip{}}, RNode{119997, 120003, RTip{}, RNode{120005, 120069, RTip{}, RTip{}}}}

def t1_121() -> RT:
  RNode{120086, 120092, RNode{120077, 120084, RTip{}, RTip{}}, RNode{120094, 120121, RTip{}, RNode{120123, 120126, RTip{}, RTip{}}}}

def t1_122() -> RT:
  RNode{120138, 120144, RNode{120134, 120134, RTip{}, RTip{}}, RNode{120146, 120485, RTip{}, RNode{120488, 120512, RTip{}, RTip{}}}}

def t1_123() -> RT:
  RNode{120598, 120628, RNode{120540, 120570, RTip{}, RNode{120572, 120596, RTip{}, RTip{}}}, RNode{120630, 120654, RTip{}, RNode{120656, 120686, RTip{}, RTip{}}}}

def t1_124() -> RT:
  RNode{120746, 120770, RNode{120714, 120744, RTip{}, RTip{}}, RNode{120772, 120779, RTip{}, RNode{122624, 122654, RTip{}, RTip{}}}}

def t1_125() -> RT:
  RNode{123136, 123180, RNode{122928, 122989, RTip{}, RTip{}}, RNode{123191, 123197, RTip{}, RNode{123214, 123214, RTip{}, RTip{}}}}

def t1_126() -> RT:
  RNode{124112, 124139, RNode{123584, 123627, RTip{}, RTip{}}, RNode{124368, 124397, RTip{}, RNode{124400, 124400, RTip{}, RTip{}}}}

def t1_127() -> RT:
  RNode{124912, 124926, RNode{124904, 124907, RTip{}, RNode{124909, 124910, RTip{}, RTip{}}}, RNode{124928, 125124, RTip{}, RNode{125184, 125251, RTip{}, RTip{}}}}

def t1_128() -> RT:
  RNode{126469, 126495, RNode{126464, 126467, RTip{}, RTip{}}, RNode{126497, 126498, RTip{}, RNode{126500, 126500, RTip{}, RTip{}}}}

def t1_129() -> RT:
  RNode{126516, 126519, RNode{126505, 126514, RTip{}, RTip{}}, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}}

def t1_130() -> RT:
  RNode{126537, 126537, RNode{126535, 126535, RTip{}, RTip{}}, RNode{126539, 126539, RTip{}, RNode{126541, 126543, RTip{}, RTip{}}}}

def t1_131() -> RT:
  RNode{126553, 126553, RNode{126548, 126548, RTip{}, RNode{126551, 126551, RTip{}, RTip{}}}, RNode{126555, 126555, RTip{}, RNode{126557, 126557, RTip{}, RTip{}}}}

def t1_132() -> RT:
  RNode{126564, 126564, RNode{126561, 126562, RTip{}, RTip{}}, RNode{126567, 126570, RTip{}, RNode{126572, 126578, RTip{}, RTip{}}}}

def t1_133() -> RT:
  RNode{126592, 126601, RNode{126585, 126588, RTip{}, RNode{126590, 126590, RTip{}, RTip{}}}, RNode{126603, 126619, RTip{}, RNode{126625, 126627, RTip{}, RTip{}}}}

def t1_134() -> RT:
  RNode{131072, 173791, RNode{126635, 126651, RTip{}, RTip{}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t1_135() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}}

def t1_119() -> RT:
  RNode{125259, 125259, RNode{120688, 120712, RNode{120128, 120132, RNode{120071, 120074, t1_120(), t1_121()}, RNode{120514, 120538, t1_122(), t1_123()}}, RNode{123536, 123565, RNode{122661, 122666, t1_124(), t1_125()}, RNode{124896, 124902, t1_126(), t1_127()}}}, RNode{126559, 126559, RNode{126530, 126530, RNode{126503, 126503, t1_128(), t1_129()}, RNode{126545, 126546, t1_130(), t1_131()}}, RNode{126629, 126633, RNode{126580, 126583, t1_132(), t1_133()}, RNode{178208, 183969, t1_134(), t1_135()}}}}

def t1() -> RT:
  RNode{43705, 43709, RNode{4256, 4293, RNode{2738, 2739, t1_0(), t1_17()}, RNode{8319, 8319, t1_34(), t1_51()}}, RNode{71352, 71352, RNode{67680, 67702, t1_68(), t1_85()}, RNode{119977, 119980, t1_102(), t1_119()}}}

def t1ia() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def t1na() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def up_1(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t1(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t1(), False{}, t1ia(), RTip{}}
        case True{}:
          UP{t1(), True{}, t1na(), RTip{}}

# \p{Lu}: 651 ranges
def t2_137() -> RT:
  RNode{192, 214, RNode{65, 90, RTip{}, RTip{}}, RNode{216, 222, RTip{}, RNode{256, 256, RTip{}, RTip{}}}}

def t2_138() -> RT:
  RNode{262, 262, RNode{260, 260, RTip{}, RTip{}}, RNode{264, 264, RTip{}, RNode{266, 266, RTip{}, RTip{}}}}

def t2_139() -> RT:
  RNode{272, 272, RNode{270, 270, RTip{}, RTip{}}, RNode{274, 274, RTip{}, RNode{276, 276, RTip{}, RTip{}}}}

def t2_140() -> RT:
  RNode{282, 282, RNode{280, 280, RTip{}, RTip{}}, RNode{284, 284, RTip{}, RNode{286, 286, RTip{}, RTip{}}}}

def t2_141() -> RT:
  RNode{292, 292, RNode{290, 290, RTip{}, RTip{}}, RNode{294, 294, RTip{}, RNode{296, 296, RTip{}, RTip{}}}}

def t2_142() -> RT:
  RNode{302, 302, RNode{300, 300, RTip{}, RTip{}}, RNode{304, 304, RTip{}, RNode{306, 306, RTip{}, RTip{}}}}

def t2_143() -> RT:
  RNode{313, 313, RNode{310, 310, RTip{}, RTip{}}, RNode{315, 315, RTip{}, RNode{317, 317, RTip{}, RTip{}}}}

def t2_144() -> RT:
  RNode{323, 323, RNode{321, 321, RTip{}, RTip{}}, RNode{325, 325, RTip{}, RNode{327, 327, RTip{}, RTip{}}}}

def t2_145() -> RT:
  RNode{334, 334, RNode{332, 332, RTip{}, RTip{}}, RNode{336, 336, RTip{}, RNode{338, 338, RTip{}, RTip{}}}}

def t2_146() -> RT:
  RNode{344, 344, RNode{342, 342, RTip{}, RTip{}}, RNode{346, 346, RTip{}, RNode{348, 348, RTip{}, RTip{}}}}

def t2_147() -> RT:
  RNode{354, 354, RNode{352, 352, RTip{}, RTip{}}, RNode{356, 356, RTip{}, RNode{358, 358, RTip{}, RTip{}}}}

def t2_148() -> RT:
  RNode{364, 364, RNode{362, 362, RTip{}, RTip{}}, RNode{366, 366, RTip{}, RNode{368, 368, RTip{}, RTip{}}}}

def t2_149() -> RT:
  RNode{374, 374, RNode{372, 372, RTip{}, RTip{}}, RNode{376, 377, RTip{}, RNode{379, 379, RTip{}, RTip{}}}}

def t2_150() -> RT:
  RNode{388, 388, RNode{385, 386, RTip{}, RTip{}}, RNode{390, 391, RTip{}, RNode{393, 395, RTip{}, RTip{}}}}

def t2_151() -> RT:
  RNode{406, 408, RNode{403, 404, RTip{}, RTip{}}, RNode{412, 413, RTip{}, RNode{415, 416, RTip{}, RTip{}}}}

def t2_152() -> RT:
  RNode{425, 425, RNode{420, 420, RTip{}, RNode{422, 423, RTip{}, RTip{}}}, RNode{428, 428, RTip{}, RNode{430, 431, RTip{}, RTip{}}}}

def t2_136() -> RT:
  RNode{330, 330, RNode{288, 288, RNode{268, 268, RNode{258, 258, t2_137(), t2_138()}, RNode{278, 278, t2_139(), t2_140()}}, RNode{308, 308, RNode{298, 298, t2_141(), t2_142()}, RNode{319, 319, t2_143(), t2_144()}}}, RNode{370, 370, RNode{350, 350, RNode{340, 340, t2_145(), t2_146()}, RNode{360, 360, t2_147(), t2_148()}}, RNode{398, 401, RNode{381, 381, t2_149(), t2_150()}, RNode{418, 418, t2_151(), t2_152()}}}}

def t2_154() -> RT:
  RNode{439, 440, RNode{437, 437, RTip{}, RTip{}}, RNode{444, 444, RTip{}, RNode{452, 452, RTip{}, RTip{}}}}

def t2_155() -> RT:
  RNode{461, 461, RNode{458, 458, RTip{}, RTip{}}, RNode{463, 463, RTip{}, RNode{465, 465, RTip{}, RTip{}}}}

def t2_156() -> RT:
  RNode{471, 471, RNode{469, 469, RTip{}, RTip{}}, RNode{473, 473, RTip{}, RNode{475, 475, RTip{}, RTip{}}}}

def t2_157() -> RT:
  RNode{482, 482, RNode{480, 480, RTip{}, RTip{}}, RNode{484, 484, RTip{}, RNode{486, 486, RTip{}, RTip{}}}}

def t2_158() -> RT:
  RNode{492, 492, RNode{490, 490, RTip{}, RTip{}}, RNode{494, 494, RTip{}, RNode{497, 497, RTip{}, RTip{}}}}

def t2_159() -> RT:
  RNode{506, 506, RNode{502, 504, RTip{}, RTip{}}, RNode{508, 508, RTip{}, RNode{510, 510, RTip{}, RTip{}}}}

def t2_160() -> RT:
  RNode{516, 516, RNode{514, 514, RTip{}, RTip{}}, RNode{518, 518, RTip{}, RNode{520, 520, RTip{}, RTip{}}}}

def t2_161() -> RT:
  RNode{528, 528, RNode{524, 524, RTip{}, RNode{526, 526, RTip{}, RTip{}}}, RNode{530, 530, RTip{}, RNode{532, 532, RTip{}, RTip{}}}}

def t2_162() -> RT:
  RNode{538, 538, RNode{536, 536, RTip{}, RTip{}}, RNode{540, 540, RTip{}, RNode{542, 542, RTip{}, RTip{}}}}

def t2_163() -> RT:
  RNode{548, 548, RNode{546, 546, RTip{}, RTip{}}, RNode{550, 550, RTip{}, RNode{552, 552, RTip{}, RTip{}}}}

def t2_164() -> RT:
  RNode{558, 558, RNode{556, 556, RTip{}, RTip{}}, RNode{560, 560, RTip{}, RNode{562, 562, RTip{}, RTip{}}}}

def t2_165() -> RT:
  RNode{577, 577, RNode{573, 574, RTip{}, RTip{}}, RNode{579, 582, RTip{}, RNode{584, 584, RTip{}, RTip{}}}}

def t2_166() -> RT:
  RNode{590, 590, RNode{588, 588, RTip{}, RTip{}}, RNode{880, 880, RTip{}, RNode{882, 882, RTip{}, RTip{}}}}

def t2_167() -> RT:
  RNode{902, 902, RNode{895, 895, RTip{}, RTip{}}, RNode{904, 906, RTip{}, RNode{908, 908, RTip{}, RTip{}}}}

def t2_168() -> RT:
  RNode{931, 939, RNode{913, 929, RTip{}, RTip{}}, RNode{975, 975, RTip{}, RNode{978, 980, RTip{}, RTip{}}}}

def t2_169() -> RT:
  RNode{990, 990, RNode{986, 986, RTip{}, RNode{988, 988, RTip{}, RTip{}}}, RNode{992, 992, RTip{}, RNode{994, 994, RTip{}, RTip{}}}}

def t2_153() -> RT:
  RNode{534, 534, RNode{488, 488, RNode{467, 467, RNode{455, 455, t2_154(), t2_155()}, RNode{478, 478, t2_156(), t2_157()}}, RNode{512, 512, RNode{500, 500, t2_158(), t2_159()}, RNode{522, 522, t2_160(), t2_161()}}}, RNode{586, 586, RNode{554, 554, RNode{544, 544, t2_162(), t2_163()}, RNode{570, 571, t2_164(), t2_165()}}, RNode{910, 911, RNode{886, 886, t2_166(), t2_167()}, RNode{984, 984, t2_168(), t2_169()}}}}

def t2_171() -> RT:
  RNode{1000, 1000, RNode{998, 998, RTip{}, RTip{}}, RNode{1002, 1002, RTip{}, RNode{1004, 1004, RTip{}, RTip{}}}}

def t2_172() -> RT:
  RNode{1015, 1015, RNode{1012, 1012, RTip{}, RTip{}}, RNode{1017, 1018, RTip{}, RNode{1021, 1071, RTip{}, RTip{}}}}

def t2_173() -> RT:
  RNode{1124, 1124, RNode{1122, 1122, RTip{}, RTip{}}, RNode{1126, 1126, RTip{}, RNode{1128, 1128, RTip{}, RTip{}}}}

def t2_174() -> RT:
  RNode{1134, 1134, RNode{1132, 1132, RTip{}, RTip{}}, RNode{1136, 1136, RTip{}, RNode{1138, 1138, RTip{}, RTip{}}}}

def t2_175() -> RT:
  RNode{1144, 1144, RNode{1142, 1142, RTip{}, RTip{}}, RNode{1146, 1146, RTip{}, RNode{1148, 1148, RTip{}, RTip{}}}}

def t2_176() -> RT:
  RNode{1162, 1162, RNode{1152, 1152, RTip{}, RTip{}}, RNode{1164, 1164, RTip{}, RNode{1166, 1166, RTip{}, RTip{}}}}

def t2_177() -> RT:
  RNode{1172, 1172, RNode{1170, 1170, RTip{}, RTip{}}, RNode{1174, 1174, RTip{}, RNode{1176, 1176, RTip{}, RTip{}}}}

def t2_178() -> RT:
  RNode{1182, 1182, RNode{1180, 1180, RTip{}, RTip{}}, RNode{1184, 1184, RTip{}, RNode{1186, 1186, RTip{}, RTip{}}}}

def t2_179() -> RT:
  RNode{1192, 1192, RNode{1190, 1190, RTip{}, RTip{}}, RNode{1194, 1194, RTip{}, RNode{1196, 1196, RTip{}, RTip{}}}}

def t2_180() -> RT:
  RNode{1202, 1202, RNode{1200, 1200, RTip{}, RTip{}}, RNode{1204, 1204, RTip{}, RNode{1206, 1206, RTip{}, RTip{}}}}

def t2_181() -> RT:
  RNode{1212, 1212, RNode{1210, 1210, RTip{}, RTip{}}, RNode{1214, 1214, RTip{}, RNode{1216, 1217, RTip{}, RTip{}}}}

def t2_182() -> RT:
  RNode{1223, 1223, RNode{1221, 1221, RTip{}, RTip{}}, RNode{1225, 1225, RTip{}, RNode{1227, 1227, RTip{}, RTip{}}}}

def t2_183() -> RT:
  RNode{1234, 1234, RNode{1232, 1232, RTip{}, RTip{}}, RNode{1236, 1236, RTip{}, RNode{1238, 1238, RTip{}, RTip{}}}}

def t2_184() -> RT:
  RNode{1244, 1244, RNode{1242, 1242, RTip{}, RTip{}}, RNode{1246, 1246, RTip{}, RNode{1248, 1248, RTip{}, RTip{}}}}

def t2_185() -> RT:
  RNode{1254, 1254, RNode{1252, 1252, RTip{}, RTip{}}, RNode{1256, 1256, RTip{}, RNode{1258, 1258, RTip{}, RTip{}}}}

def t2_186() -> RT:
  RNode{1266, 1266, RNode{1262, 1262, RTip{}, RNode{1264, 1264, RTip{}, RTip{}}}, RNode{1268, 1268, RTip{}, RNode{1270, 1270, RTip{}, RTip{}}}}

def t2_170() -> RT:
  RNode{1188, 1188, RNode{1140, 1140, RNode{1120, 1120, RNode{1006, 1006, t2_171(), t2_172()}, RNode{1130, 1130, t2_173(), t2_174()}}, RNode{1168, 1168, RNode{1150, 1150, t2_175(), t2_176()}, RNode{1178, 1178, t2_177(), t2_178()}}}, RNode{1229, 1229, RNode{1208, 1208, RNode{1198, 1198, t2_179(), t2_180()}, RNode{1219, 1219, t2_181(), t2_182()}}, RNode{1250, 1250, RNode{1240, 1240, t2_183(), t2_184()}, RNode{1260, 1260, t2_185(), t2_186()}}}}

def t2_188() -> RT:
  RNode{1276, 1276, RNode{1274, 1274, RTip{}, RTip{}}, RNode{1278, 1278, RTip{}, RNode{1280, 1280, RTip{}, RTip{}}}}

def t2_189() -> RT:
  RNode{1286, 1286, RNode{1284, 1284, RTip{}, RTip{}}, RNode{1288, 1288, RTip{}, RNode{1290, 1290, RTip{}, RTip{}}}}

def t2_190() -> RT:
  RNode{1296, 1296, RNode{1294, 1294, RTip{}, RTip{}}, RNode{1298, 1298, RTip{}, RNode{1300, 1300, RTip{}, RTip{}}}}

def t2_191() -> RT:
  RNode{1306, 1306, RNode{1304, 1304, RTip{}, RTip{}}, RNode{1308, 1308, RTip{}, RNode{1310, 1310, RTip{}, RTip{}}}}

def t2_192() -> RT:
  RNode{1316, 1316, RNode{1314, 1314, RTip{}, RTip{}}, RNode{1318, 1318, RTip{}, RNode{1320, 1320, RTip{}, RTip{}}}}

def t2_193() -> RT:
  RNode{1326, 1326, RNode{1324, 1324, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, RNode{4256, 4293, RTip{}, RTip{}}}}

def t2_194() -> RT:
  RNode{5024, 5109, RNode{4301, 4301, RTip{}, RTip{}}, RNode{7305, 7305, RTip{}, RNode{7312, 7354, RTip{}, RTip{}}}}

def t2_195() -> RT:
  RNode{7684, 7684, RNode{7680, 7680, RTip{}, RNode{7682, 7682, RTip{}, RTip{}}}, RNode{7686, 7686, RTip{}, RNode{7688, 7688, RTip{}, RTip{}}}}

def t2_196() -> RT:
  RNode{7694, 7694, RNode{7692, 7692, RTip{}, RTip{}}, RNode{7696, 7696, RTip{}, RNode{7698, 7698, RTip{}, RTip{}}}}

def t2_197() -> RT:
  RNode{7704, 7704, RNode{7702, 7702, RTip{}, RTip{}}, RNode{7706, 7706, RTip{}, RNode{7708, 7708, RTip{}, RTip{}}}}

def t2_198() -> RT:
  RNode{7714, 7714, RNode{7712, 7712, RTip{}, RTip{}}, RNode{7716, 7716, RTip{}, RNode{7718, 7718, RTip{}, RTip{}}}}

def t2_199() -> RT:
  RNode{7724, 7724, RNode{7722, 7722, RTip{}, RTip{}}, RNode{7726, 7726, RTip{}, RNode{7728, 7728, RTip{}, RTip{}}}}

def t2_200() -> RT:
  RNode{7734, 7734, RNode{7732, 7732, RTip{}, RTip{}}, RNode{7736, 7736, RTip{}, RNode{7738, 7738, RTip{}, RTip{}}}}

def t2_201() -> RT:
  RNode{7744, 7744, RNode{7742, 7742, RTip{}, RTip{}}, RNode{7746, 7746, RTip{}, RNode{7748, 7748, RTip{}, RTip{}}}}

def t2_202() -> RT:
  RNode{7754, 7754, RNode{7752, 7752, RTip{}, RTip{}}, RNode{7756, 7756, RTip{}, RNode{7758, 7758, RTip{}, RTip{}}}}

def t2_203() -> RT:
  RNode{7766, 7766, RNode{7762, 7762, RTip{}, RNode{7764, 7764, RTip{}, RTip{}}}, RNode{7768, 7768, RTip{}, RNode{7770, 7770, RTip{}, RTip{}}}}

def t2_187() -> RT:
  RNode{7690, 7690, RNode{1312, 1312, RNode{1292, 1292, RNode{1282, 1282, t2_188(), t2_189()}, RNode{1302, 1302, t2_190(), t2_191()}}, RNode{4295, 4295, RNode{1322, 1322, t2_192(), t2_193()}, RNode{7357, 7359, t2_194(), t2_195()}}}, RNode{7730, 7730, RNode{7710, 7710, RNode{7700, 7700, t2_196(), t2_197()}, RNode{7720, 7720, t2_198(), t2_199()}}, RNode{7750, 7750, RNode{7740, 7740, t2_200(), t2_201()}, RNode{7760, 7760, t2_202(), t2_203()}}}}

def t2_205() -> RT:
  RNode{7776, 7776, RNode{7774, 7774, RTip{}, RTip{}}, RNode{7778, 7778, RTip{}, RNode{7780, 7780, RTip{}, RTip{}}}}

def t2_206() -> RT:
  RNode{7786, 7786, RNode{7784, 7784, RTip{}, RTip{}}, RNode{7788, 7788, RTip{}, RNode{7790, 7790, RTip{}, RTip{}}}}

def t2_207() -> RT:
  RNode{7796, 7796, RNode{7794, 7794, RTip{}, RTip{}}, RNode{7798, 7798, RTip{}, RNode{7800, 7800, RTip{}, RTip{}}}}

def t2_208() -> RT:
  RNode{7806, 7806, RNode{7804, 7804, RTip{}, RTip{}}, RNode{7808, 7808, RTip{}, RNode{7810, 7810, RTip{}, RTip{}}}}

def t2_209() -> RT:
  RNode{7816, 7816, RNode{7814, 7814, RTip{}, RTip{}}, RNode{7818, 7818, RTip{}, RNode{7820, 7820, RTip{}, RTip{}}}}

def t2_210() -> RT:
  RNode{7826, 7826, RNode{7824, 7824, RTip{}, RTip{}}, RNode{7828, 7828, RTip{}, RNode{7838, 7838, RTip{}, RTip{}}}}

def t2_211() -> RT:
  RNode{7844, 7844, RNode{7842, 7842, RTip{}, RTip{}}, RNode{7846, 7846, RTip{}, RNode{7848, 7848, RTip{}, RTip{}}}}

def t2_212() -> RT:
  RNode{7854, 7854, RNode{7852, 7852, RTip{}, RTip{}}, RNode{7856, 7856, RTip{}, RNode{7858, 7858, RTip{}, RTip{}}}}

def t2_213() -> RT:
  RNode{7864, 7864, RNode{7862, 7862, RTip{}, RTip{}}, RNode{7866, 7866, RTip{}, RNode{7868, 7868, RTip{}, RTip{}}}}

def t2_214() -> RT:
  RNode{7874, 7874, RNode{7872, 7872, RTip{}, RTip{}}, RNode{7876, 7876, RTip{}, RNode{7878, 7878, RTip{}, RTip{}}}}

def t2_215() -> RT:
  RNode{7884, 7884, RNode{7882, 7882, RTip{}, RTip{}}, RNode{7886, 7886, RTip{}, RNode{7888, 7888, RTip{}, RTip{}}}}

def t2_216() -> RT:
  RNode{7894, 7894, RNode{7892, 7892, RTip{}, RTip{}}, RNode{7896, 7896, RTip{}, RNode{7898, 7898, RTip{}, RTip{}}}}

def t2_217() -> RT:
  RNode{7904, 7904, RNode{7902, 7902, RTip{}, RTip{}}, RNode{7906, 7906, RTip{}, RNode{7908, 7908, RTip{}, RTip{}}}}

def t2_218() -> RT:
  RNode{7914, 7914, RNode{7912, 7912, RTip{}, RTip{}}, RNode{7916, 7916, RTip{}, RNode{7918, 7918, RTip{}, RTip{}}}}

def t2_219() -> RT:
  RNode{7924, 7924, RNode{7922, 7922, RTip{}, RTip{}}, RNode{7926, 7926, RTip{}, RNode{7928, 7928, RTip{}, RTip{}}}}

def t2_220() -> RT:
  RNode{7944, 7951, RNode{7932, 7932, RTip{}, RNode{7934, 7934, RTip{}, RTip{}}}, RNode{7960, 7965, RTip{}, RNode{7976, 7983, RTip{}, RTip{}}}}

def t2_204() -> RT:
  RNode{7860, 7860, RNode{7812, 7812, RNode{7792, 7792, RNode{7782, 7782, t2_205(), t2_206()}, RNode{7802, 7802, t2_207(), t2_208()}}, RNode{7840, 7840, RNode{7822, 7822, t2_209(), t2_210()}, RNode{7850, 7850, t2_211(), t2_212()}}}, RNode{7900, 7900, RNode{7880, 7880, RNode{7870, 7870, t2_213(), t2_214()}, RNode{7890, 7890, t2_215(), t2_216()}}, RNode{7920, 7920, RNode{7910, 7910, t2_217(), t2_218()}, RNode{7930, 7930, t2_219(), t2_220()}}}}

def t2_222() -> RT:
  RNode{8025, 8025, RNode{8008, 8013, RTip{}, RTip{}}, RNode{8027, 8027, RTip{}, RNode{8029, 8029, RTip{}, RTip{}}}}

def t2_223() -> RT:
  RNode{8120, 8123, RNode{8040, 8047, RTip{}, RTip{}}, RNode{8136, 8139, RTip{}, RNode{8152, 8155, RTip{}, RTip{}}}}

def t2_224() -> RT:
  RNode{8450, 8450, RNode{8184, 8187, RTip{}, RTip{}}, RNode{8455, 8455, RTip{}, RNode{8459, 8461, RTip{}, RTip{}}}}

def t2_225() -> RT:
  RNode{8473, 8477, RNode{8469, 8469, RTip{}, RTip{}}, RNode{8484, 8484, RTip{}, RNode{8486, 8486, RTip{}, RTip{}}}}

def t2_226() -> RT:
  RNode{8496, 8499, RNode{8490, 8493, RTip{}, RTip{}}, RNode{8510, 8511, RTip{}, RNode{8517, 8517, RTip{}, RTip{}}}}

def t2_227() -> RT:
  RNode{11360, 11360, RNode{11264, 11311, RTip{}, RTip{}}, RNode{11362, 11364, RTip{}, RNode{11367, 11367, RTip{}, RTip{}}}}

def t2_228() -> RT:
  RNode{11373, 11376, RNode{11371, 11371, RTip{}, RTip{}}, RNode{11378, 11378, RTip{}, RNode{11381, 11381, RTip{}, RTip{}}}}

def t2_229() -> RT:
  RNode{11398, 11398, RNode{11394, 11394, RTip{}, RNode{11396, 11396, RTip{}, RTip{}}}, RNode{11400, 11400, RTip{}, RNode{11402, 11402, RTip{}, RTip{}}}}

def t2_230() -> RT:
  RNode{11408, 11408, RNode{11406, 11406, RTip{}, RTip{}}, RNode{11410, 11410, RTip{}, RNode{11412, 11412, RTip{}, RTip{}}}}

def t2_231() -> RT:
  RNode{11418, 11418, RNode{11416, 11416, RTip{}, RTip{}}, RNode{11420, 11420, RTip{}, RNode{11422, 11422, RTip{}, RTip{}}}}

def t2_232() -> RT:
  RNode{11428, 11428, RNode{11426, 11426, RTip{}, RTip{}}, RNode{11430, 11430, RTip{}, RNode{11432, 11432, RTip{}, RTip{}}}}

def t2_233() -> RT:
  RNode{11438, 11438, RNode{11436, 11436, RTip{}, RTip{}}, RNode{11440, 11440, RTip{}, RNode{11442, 11442, RTip{}, RTip{}}}}

def t2_234() -> RT:
  RNode{11448, 11448, RNode{11446, 11446, RTip{}, RTip{}}, RNode{11450, 11450, RTip{}, RNode{11452, 11452, RTip{}, RTip{}}}}

def t2_235() -> RT:
  RNode{11458, 11458, RNode{11456, 11456, RTip{}, RTip{}}, RNode{11460, 11460, RTip{}, RNode{11462, 11462, RTip{}, RTip{}}}}

def t2_236() -> RT:
  RNode{11468, 11468, RNode{11466, 11466, RTip{}, RTip{}}, RNode{11470, 11470, RTip{}, RNode{11472, 11472, RTip{}, RTip{}}}}

def t2_237() -> RT:
  RNode{11480, 11480, RNode{11476, 11476, RTip{}, RNode{11478, 11478, RTip{}, RTip{}}}, RNode{11482, 11482, RTip{}, RNode{11484, 11484, RTip{}, RTip{}}}}

def t2_221() -> RT:
  RNode{11404, 11404, RNode{8488, 8488, RNode{8168, 8172, RNode{8031, 8031, t2_222(), t2_223()}, RNode{8464, 8466, t2_224(), t2_225()}}, RNode{11369, 11369, RNode{8579, 8579, t2_226(), t2_227()}, RNode{11390, 11392, t2_228(), t2_229()}}}, RNode{11444, 11444, RNode{11424, 11424, RNode{11414, 11414, t2_230(), t2_231()}, RNode{11434, 11434, t2_232(), t2_233()}}, RNode{11464, 11464, RNode{11454, 11454, t2_234(), t2_235()}, RNode{11474, 11474, t2_236(), t2_237()}}}}

def t2_239() -> RT:
  RNode{11490, 11490, RNode{11488, 11488, RTip{}, RTip{}}, RNode{11499, 11499, RTip{}, RNode{11501, 11501, RTip{}, RTip{}}}}

def t2_240() -> RT:
  RNode{42562, 42562, RNode{42560, 42560, RTip{}, RTip{}}, RNode{42564, 42564, RTip{}, RNode{42566, 42566, RTip{}, RTip{}}}}

def t2_241() -> RT:
  RNode{42572, 42572, RNode{42570, 42570, RTip{}, RTip{}}, RNode{42574, 42574, RTip{}, RNode{42576, 42576, RTip{}, RTip{}}}}

def t2_242() -> RT:
  RNode{42582, 42582, RNode{42580, 42580, RTip{}, RTip{}}, RNode{42584, 42584, RTip{}, RNode{42586, 42586, RTip{}, RTip{}}}}

def t2_243() -> RT:
  RNode{42592, 42592, RNode{42590, 42590, RTip{}, RTip{}}, RNode{42594, 42594, RTip{}, RNode{42596, 42596, RTip{}, RTip{}}}}

def t2_244() -> RT:
  RNode{42602, 42602, RNode{42600, 42600, RTip{}, RTip{}}, RNode{42604, 42604, RTip{}, RNode{42624, 42624, RTip{}, RTip{}}}}

def t2_245() -> RT:
  RNode{42630, 42630, RNode{42628, 42628, RTip{}, RTip{}}, RNode{42632, 42632, RTip{}, RNode{42634, 42634, RTip{}, RTip{}}}}

def t2_246() -> RT:
  RNode{42640, 42640, RNode{42638, 42638, RTip{}, RTip{}}, RNode{42642, 42642, RTip{}, RNode{42644, 42644, RTip{}, RTip{}}}}

def t2_247() -> RT:
  RNode{42650, 42650, RNode{42648, 42648, RTip{}, RTip{}}, RNode{42786, 42786, RTip{}, RNode{42788, 42788, RTip{}, RTip{}}}}

def t2_248() -> RT:
  RNode{42794, 42794, RNode{42792, 42792, RTip{}, RTip{}}, RNode{42796, 42796, RTip{}, RNode{42798, 42798, RTip{}, RTip{}}}}

def t2_249() -> RT:
  RNode{42806, 42806, RNode{42804, 42804, RTip{}, RTip{}}, RNode{42808, 42808, RTip{}, RNode{42810, 42810, RTip{}, RTip{}}}}

def t2_250() -> RT:
  RNode{42816, 42816, RNode{42814, 42814, RTip{}, RTip{}}, RNode{42818, 42818, RTip{}, RNode{42820, 42820, RTip{}, RTip{}}}}

def t2_251() -> RT:
  RNode{42826, 42826, RNode{42824, 42824, RTip{}, RTip{}}, RNode{42828, 42828, RTip{}, RNode{42830, 42830, RTip{}, RTip{}}}}

def t2_252() -> RT:
  RNode{42836, 42836, RNode{42834, 42834, RTip{}, RTip{}}, RNode{42838, 42838, RTip{}, RNode{42840, 42840, RTip{}, RTip{}}}}

def t2_253() -> RT:
  RNode{42846, 42846, RNode{42844, 42844, RTip{}, RTip{}}, RNode{42848, 42848, RTip{}, RNode{42850, 42850, RTip{}, RTip{}}}}

def t2_254() -> RT:
  RNode{42858, 42858, RNode{42854, 42854, RTip{}, RNode{42856, 42856, RTip{}, RTip{}}}, RNode{42860, 42860, RTip{}, RNode{42862, 42862, RTip{}, RTip{}}}}

def t2_238() -> RT:
  RNode{42646, 42646, RNode{42588, 42588, RNode{42568, 42568, RNode{11506, 11506, t2_239(), t2_240()}, RNode{42578, 42578, t2_241(), t2_242()}}, RNode{42626, 42626, RNode{42598, 42598, t2_243(), t2_244()}, RNode{42636, 42636, t2_245(), t2_246()}}}, RNode{42822, 42822, RNode{42802, 42802, RNode{42790, 42790, t2_247(), t2_248()}, RNode{42812, 42812, t2_249(), t2_250()}}, RNode{42842, 42842, RNode{42832, 42832, t2_251(), t2_252()}, RNode{42852, 42852, t2_253(), t2_254()}}}}

def t2_256() -> RT:
  RNode{42877, 42878, RNode{42875, 42875, RTip{}, RTip{}}, RNode{42880, 42880, RTip{}, RNode{42882, 42882, RTip{}, RTip{}}}}

def t2_257() -> RT:
  RNode{42891, 42891, RNode{42886, 42886, RTip{}, RTip{}}, RNode{42893, 42893, RTip{}, RNode{42896, 42896, RTip{}, RTip{}}}}

def t2_258() -> RT:
  RNode{42904, 42904, RNode{42902, 42902, RTip{}, RTip{}}, RNode{42906, 42906, RTip{}, RNode{42908, 42908, RTip{}, RTip{}}}}

def t2_259() -> RT:
  RNode{42914, 42914, RNode{42912, 42912, RTip{}, RTip{}}, RNode{42916, 42916, RTip{}, RNode{42918, 42918, RTip{}, RTip{}}}}

def t2_260() -> RT:
  RNode{42928, 42932, RNode{42922, 42926, RTip{}, RTip{}}, RNode{42934, 42934, RTip{}, RNode{42936, 42936, RTip{}, RTip{}}}}

def t2_261() -> RT:
  RNode{42942, 42942, RNode{42940, 42940, RTip{}, RTip{}}, RNode{42944, 42944, RTip{}, RNode{42946, 42946, RTip{}, RTip{}}}}

def t2_262() -> RT:
  RNode{42955, 42956, RNode{42953, 42953, RTip{}, RTip{}}, RNode{42960, 42960, RTip{}, RNode{42966, 42966, RTip{}, RTip{}}}}

def t2_263() -> RT:
  RNode{42997, 42997, RNode{42970, 42970, RTip{}, RNode{42972, 42972, RTip{}, RTip{}}}, RNode{65313, 65338, RTip{}, RNode{66560, 66599, RTip{}, RTip{}}}}

def t2_264() -> RT:
  RNode{66940, 66954, RNode{66928, 66938, RTip{}, RTip{}}, RNode{66956, 66962, RTip{}, RNode{66964, 66965, RTip{}, RTip{}}}}

def t2_265() -> RT:
  RNode{71840, 71871, RNode{68944, 68965, RTip{}, RTip{}}, RNode{93760, 93791, RTip{}, RNode{119808, 119833, RTip{}, RTip{}}}}

def t2_266() -> RT:
  RNode{119964, 119964, RNode{119912, 119937, RTip{}, RTip{}}, RNode{119966, 119967, RTip{}, RNode{119970, 119970, RTip{}, RTip{}}}}

def t2_267() -> RT:
  RNode{119982, 119989, RNode{119977, 119980, RTip{}, RTip{}}, RNode{120016, 120041, RTip{}, RNode{120068, 120069, RTip{}, RTip{}}}}

def t2_268() -> RT:
  RNode{120086, 120092, RNode{120077, 120084, RTip{}, RTip{}}, RNode{120120, 120121, RTip{}, RNode{120123, 120126, RTip{}, RTip{}}}}

def t2_269() -> RT:
  RNode{120138, 120144, RNode{120134, 120134, RTip{}, RTip{}}, RNode{120172, 120197, RTip{}, RNode{120224, 120249, RTip{}, RTip{}}}}

def t2_270() -> RT:
  RNode{120380, 120405, RNode{120328, 120353, RTip{}, RTip{}}, RNode{120432, 120457, RTip{}, RNode{120488, 120512, RTip{}, RTip{}}}}

def t2_271() -> RT:
  RNode{120720, 120744, RNode{120604, 120628, RTip{}, RNode{120662, 120686, RTip{}, RTip{}}}, RNode{120778, 120778, RTip{}, RNode{125184, 125217, RTip{}, RTip{}}}}

def t2_255() -> RT:
  RNode{66736, 66771, RNode{42920, 42920, RNode{42898, 42898, RNode{42884, 42884, t2_256(), t2_257()}, RNode{42910, 42910, t2_258(), t2_259()}}, RNode{42948, 42951, RNode{42938, 42938, t2_260(), t2_261()}, RNode{42968, 42968, t2_262(), t2_263()}}}, RNode{120071, 120074, RNode{119860, 119885, RNode{68736, 68786, t2_264(), t2_265()}, RNode{119973, 119974, t2_266(), t2_267()}}, RNode{120276, 120301, RNode{120128, 120132, t2_268(), t2_269()}, RNode{120546, 120570, t2_270(), t2_271()}}}}

def t2() -> RT:
  RNode{7772, 7772, RNode{996, 996, RNode{433, 435, t2_136(), t2_153()}, RNode{1272, 1272, t2_170(), t2_187()}}, RNode{11486, 11486, RNode{7992, 7999, t2_204(), t2_221()}, RNode{42873, 42873, t2_238(), t2_255()}}}

def t2io_273() -> RT:
  RNode{192, 214, RTip{}, RTip{}}

def t2io_274() -> RT:
  RNode{306, 311, RTip{}, RTip{}}

def t2io_275() -> RT:
  RNode{398, 425, RTip{}, RTip{}}

def t2io_276() -> RT:
  RNode{497, 544, RTip{}, RTip{}}

def t2io_277() -> RT:
  RNode{598, 599, RTip{}, RTip{}}

def t2io_278() -> RT:
  RNode{608, 609, RTip{}, RTip{}}

def t2io_272() -> RT:
  RNode{428, 441, RNode{216, 246, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{181, 181, RTip{}, t2io_273()}}, RNode{313, 328, RNode{248, 304, RTip{}, t2io_274()}, RNode{330, 396, RTip{}, t2io_275()}}}, RNode{546, 563, RNode{447, 447, RNode{444, 445, RTip{}, RTip{}}, RNode{452, 495, RTip{}, t2io_276()}}, RNode{601, 601, RNode{570, 596, RTip{}, t2io_277()}, RNode{603, 604, RTip{}, t2io_278()}}}}

def t2io_280() -> RT:
  RNode{629, 629, RTip{}, RTip{}}

def t2io_281() -> RT:
  RNode{642, 643, RTip{}, RTip{}}

def t2io_282() -> RT:
  RNode{669, 670, RTip{}, RTip{}}

def t2io_283() -> RT:
  RNode{895, 895, RTip{}, RTip{}}

def t2io_284() -> RT:
  RNode{908, 908, RTip{}, RTip{}}

def t2io_285() -> RT:
  RNode{931, 943, RTip{}, RTip{}}

def t2io_279() -> RT:
  RNode{837, 837, RNode{637, 637, RNode{623, 623, RNode{616, 620, RTip{}, RTip{}}, RNode{625, 626, RTip{}, t2io_280()}}, RNode{647, 652, RNode{640, 640, RTip{}, t2io_281()}, RNode{658, 658, RTip{}, t2io_282()}}}, RNode{902, 902, RNode{886, 887, RNode{880, 883, RTip{}, RTip{}}, RNode{891, 893, RTip{}, t2io_283()}}, RNode{910, 911, RNode{904, 906, RTip{}, t2io_284()}, RNode{913, 929, RTip{}, t2io_285()}}}}

def t2io_287() -> RT:
  RNode{1329, 1366, RTip{}, RTip{}}

def t2io_288() -> RT:
  RNode{4295, 4295, RTip{}, RTip{}}

def t2io_289() -> RT:
  RNode{4349, 4351, RTip{}, RTip{}}

def t2io_290() -> RT:
  RNode{7357, 7359, RTip{}, RTip{}}

def t2io_291() -> RT:
  RNode{7566, 7566, RTip{}, RTip{}}

def t2io_292() -> RT:
  RNode{7838, 7838, RTip{}, RTip{}}

def t2io_286() -> RT:
  RNode{5024, 5109, RNode{1377, 1414, RNode{1021, 1153, RNode{1015, 1019, RTip{}, RTip{}}, RNode{1162, 1327, RTip{}, t2io_287()}}, RNode{4301, 4301, RNode{4256, 4293, RTip{}, t2io_288()}, RNode{4304, 4346, RTip{}, t2io_289()}}}, RNode{7545, 7545, RNode{7296, 7306, RNode{5112, 5117, RTip{}, RTip{}}, RNode{7312, 7354, RTip{}, t2io_290()}}, RNode{7680, 7829, RNode{7549, 7549, RTip{}, t2io_291()}, RNode{7835, 7835, RTip{}, t2io_292()}}}}

def t2io_294() -> RT:
  RNode{8017, 8017, RTip{}, RTip{}}

def t2io_295() -> RT:
  RNode{8023, 8023, RTip{}, RTip{}}

def t2io_296() -> RT:
  RNode{8029, 8029, RTip{}, RTip{}}

def t2io_297() -> RT:
  RNode{8136, 8139, RTip{}, RTip{}}

def t2io_298() -> RT:
  RNode{8160, 8161, RTip{}, RTip{}}

def t2io_299() -> RT:
  RNode{8184, 8187, RTip{}, RTip{}}

def t2io_293() -> RT:
  RNode{8031, 8061, RNode{8019, 8019, RNode{7968, 8005, RNode{7960, 7965, RTip{}, RTip{}}, RNode{8008, 8013, RTip{}, t2io_294()}}, RNode{8025, 8025, RNode{8021, 8021, RTip{}, t2io_295()}, RNode{8027, 8027, RTip{}, t2io_296()}}}, RNode{8144, 8145, RNode{8120, 8123, RNode{8112, 8113, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, t2io_297()}}, RNode{8165, 8165, RNode{8152, 8155, RTip{}, t2io_298()}, RNode{8168, 8172, RTip{}, t2io_299()}}}}

def t2io_301() -> RT:
  RNode{8469, 8469, RTip{}, RTip{}}

def t2io_302() -> RT:
  RNode{8486, 8486, RTip{}, RTip{}}

def t2io_303() -> RT:
  RNode{8496, 8499, RTip{}, RTip{}}

def t2io_304() -> RT:
  RNode{11264, 11376, RTip{}, RTip{}}

def t2io_305() -> RT:
  RNode{11390, 11491, RTip{}, RTip{}}

def t2io_306() -> RT:
  RNode{11520, 11557, RTip{}, RTip{}}

def t2io_300() -> RT:
  RNode{8510, 8511, RNode{8473, 8477, RNode{8459, 8461, RNode{8455, 8455, RTip{}, RTip{}}, RNode{8464, 8466, RTip{}, t2io_301()}}, RNode{8488, 8488, RNode{8484, 8484, RTip{}, t2io_302()}, RNode{8490, 8493, RTip{}, t2io_303()}}}, RNode{11378, 11379, RNode{8526, 8526, RNode{8517, 8517, RTip{}, RTip{}}, RNode{8579, 8580, RTip{}, t2io_304()}}, RNode{11499, 11502, RNode{11381, 11382, RTip{}, t2io_305()}, RNode{11506, 11507, RTip{}, t2io_306()}}}}

def t2io_308() -> RT:
  RNode{42786, 42799, RTip{}, RTip{}}

def t2io_309() -> RT:
  RNode{42891, 42893, RTip{}, RTip{}}

def t2io_310() -> RT:
  RNode{42928, 42957, RTip{}, RTip{}}

def t2io_311() -> RT:
  RNode{43888, 43967, RTip{}, RTip{}}

def t2io_312() -> RT:
  RNode{66560, 66639, RTip{}, RTip{}}

def t2io_313() -> RT:
  RNode{66928, 66938, RTip{}, RTip{}}

def t2io_307() -> RT:
  RNode{42960, 42961, RNode{42802, 42863, RNode{42560, 42605, RNode{11565, 11565, RTip{}, RTip{}}, RNode{42624, 42651, RTip{}, t2io_308()}}, RNode{42896, 42900, RNode{42873, 42887, RTip{}, t2io_309()}, RNode{42902, 42926, RTip{}, t2io_310()}}}, RNode{65313, 65338, RNode{42997, 42998, RNode{42966, 42972, RTip{}, RTip{}}, RNode{43859, 43859, RTip{}, t2io_311()}}, RNode{66736, 66771, RNode{65345, 65370, RTip{}, t2io_312()}, RNode{66776, 66811, RTip{}, t2io_313()}}}}

def t2io_315() -> RT:
  RNode{66979, 66993, RTip{}, RTip{}}

def t2io_316() -> RT:
  RNode{68736, 68786, RTip{}, RTip{}}

def t2io_317() -> RT:
  RNode{68976, 68997, RTip{}, RTip{}}

def t2io_318() -> RT:
  RNode{119912, 119937, RTip{}, RTip{}}

def t2io_319() -> RT:
  RNode{119970, 119970, RTip{}, RTip{}}

def t2io_320() -> RT:
  RNode{119982, 119989, RTip{}, RTip{}}

def t2io_314() -> RT:
  RNode{71840, 71903, RNode{66995, 67001, RNode{66964, 66965, RNode{66956, 66962, RTip{}, RTip{}}, RNode{66967, 66977, RTip{}, t2io_315()}}, RNode{68800, 68850, RNode{67003, 67004, RTip{}, t2io_316()}, RNode{68944, 68965, RTip{}, t2io_317()}}}, RNode{119964, 119964, RNode{119808, 119833, RNode{93760, 93823, RTip{}, RTip{}}, RNode{119860, 119885, RTip{}, t2io_318()}}, RNode{119973, 119974, RNode{119966, 119967, RTip{}, t2io_319()}, RNode{119977, 119980, RTip{}, t2io_320()}}}}

def t2io_322() -> RT:
  RNode{120086, 120092, RTip{}, RTip{}}

def t2io_323() -> RT:
  RNode{120128, 120132, RTip{}, RTip{}}

def t2io_324() -> RT:
  RNode{120172, 120197, RTip{}, RTip{}}

def t2io_325() -> RT:
  RNode{120328, 120353, RTip{}, RTip{}}

def t2io_326() -> RT:
  RNode{120488, 120512, RTip{}, RTip{}}

def t2io_327() -> RT:
  RNode{120662, 120686, RTip{}, RTip{}}

def t2io_328() -> RT:
  RNode{125184, 125251, RTip{}, RTip{}}

def t2io_321() -> RT:
  RNode{120224, 120249, RNode{120120, 120121, RNode{120071, 120074, RNode{120068, 120069, RTip{}, RTip{}}, RNode{120077, 120084, RTip{}, t2io_322()}}, RNode{120134, 120134, RNode{120123, 120126, RTip{}, t2io_323()}, RNode{120138, 120144, RTip{}, t2io_324()}}}, RNode{120546, 120570, RNode{120380, 120405, RNode{120276, 120301, RTip{}, t2io_325()}, RNode{120432, 120457, RTip{}, t2io_326()}}, RNode{120720, 120744, RNode{120604, 120628, RTip{}, t2io_327()}, RNode{120778, 120778, RTip{}, t2io_328()}}}}

def t2io() -> RT:
  RNode{8450, 8450, RNode{945, 1013, RNode{611, 614, t2io_272(), t2io_279()}, RNode{7840, 7957, t2io_286(), t2io_293()}}, RNode{66940, 66954, RNode{11559, 11559, t2io_300(), t2io_307()}, RNode{120016, 120041, t2io_314(), t2io_321()}}}

def t2no_329() -> RT:
  RNode{981, 8449, RNode{0, 303, RTip{}, RNode{305, 977, RTip{}, RTip{}}}, RNode{8451, 8454, RTip{}, RNode{8456, 8458, RTip{}, RTip{}}}}

def t2no_330() -> RT:
  RNode{8478, 8483, RNode{8467, 8468, RTip{}, RNode{8470, 8472, RTip{}, RTip{}}}, RNode{8485, 8487, RTip{}, RNode{8489, 8491, RTip{}, RTip{}}}}

def t2no_331() -> RT:
  RNode{8512, 8516, RNode{8498, 8498, RTip{}, RNode{8500, 8509, RTip{}, RTip{}}}, RNode{8518, 119807, RTip{}, RNode{119834, 119859, RTip{}, RTip{}}}}

def t2no_332() -> RT:
  RNode{119968, 119969, RNode{119938, 119963, RTip{}, RNode{119965, 119965, RTip{}, RTip{}}}, RNode{119971, 119972, RTip{}, RNode{119975, 119976, RTip{}, RTip{}}}}

def t2no_333() -> RT:
  RNode{120070, 120070, RNode{119990, 120015, RTip{}, RNode{120042, 120067, RTip{}, RTip{}}}, RNode{120075, 120076, RTip{}, RNode{120085, 120085, RTip{}, RTip{}}}}

def t2no_334() -> RT:
  RNode{120133, 120133, RNode{120122, 120122, RTip{}, RNode{120127, 120127, RTip{}, RTip{}}}, RNode{120135, 120137, RTip{}, RNode{120145, 120171, RTip{}, RTip{}}}}

def t2no_335() -> RT:
  RNode{120354, 120379, RNode{120250, 120275, RTip{}, RNode{120302, 120327, RTip{}, RTip{}}}, RNode{120406, 120431, RTip{}, RNode{120458, 120487, RTip{}, RTip{}}}}

def t2no_336() -> RT:
  RNode{120687, 120719, RNode{120571, 120603, RTip{}, RNode{120629, 120661, RTip{}, RTip{}}}, RNode{120745, 120777, RTip{}, RNode{120779, 1114111, RTip{}, RTip{}}}}

def t2no() -> RT:
  RNode{119981, 119981, RNode{8494, 8495, RNode{8462, 8463, t2no_329(), t2no_330()}, RNode{119886, 119911, t2no_331(), t2no_332()}}, RNode{120198, 120223, RNode{120093, 120119, t2no_333(), t2no_334()}, RNode{120513, 120545, t2no_335(), t2no_336()}}}

def up_2(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t2(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t2io(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t2no(), False{}, RTip{}, RTip{}}

# \p{Ll}: 662 ranges
def t3_338() -> RT:
  RNode{181, 181, RNode{97, 122, RTip{}, RTip{}}, RNode{223, 246, RTip{}, RNode{248, 255, RTip{}, RTip{}}}}

def t3_339() -> RT:
  RNode{261, 261, RNode{259, 259, RTip{}, RTip{}}, RNode{263, 263, RTip{}, RNode{265, 265, RTip{}, RTip{}}}}

def t3_340() -> RT:
  RNode{271, 271, RNode{269, 269, RTip{}, RTip{}}, RNode{273, 273, RTip{}, RNode{275, 275, RTip{}, RTip{}}}}

def t3_341() -> RT:
  RNode{281, 281, RNode{279, 279, RTip{}, RTip{}}, RNode{283, 283, RTip{}, RNode{285, 285, RTip{}, RTip{}}}}

def t3_342() -> RT:
  RNode{291, 291, RNode{289, 289, RTip{}, RTip{}}, RNode{293, 293, RTip{}, RNode{295, 295, RTip{}, RTip{}}}}

def t3_343() -> RT:
  RNode{301, 301, RNode{299, 299, RTip{}, RTip{}}, RNode{303, 303, RTip{}, RNode{305, 305, RTip{}, RTip{}}}}

def t3_344() -> RT:
  RNode{311, 312, RNode{309, 309, RTip{}, RTip{}}, RNode{314, 314, RTip{}, RNode{316, 316, RTip{}, RTip{}}}}

def t3_345() -> RT:
  RNode{324, 324, RNode{320, 320, RTip{}, RNode{322, 322, RTip{}, RTip{}}}, RNode{326, 326, RTip{}, RNode{328, 329, RTip{}, RTip{}}}}

def t3_346() -> RT:
  RNode{335, 335, RNode{333, 333, RTip{}, RTip{}}, RNode{337, 337, RTip{}, RNode{339, 339, RTip{}, RTip{}}}}

def t3_347() -> RT:
  RNode{345, 345, RNode{343, 343, RTip{}, RTip{}}, RNode{347, 347, RTip{}, RNode{349, 349, RTip{}, RTip{}}}}

def t3_348() -> RT:
  RNode{355, 355, RNode{353, 353, RTip{}, RTip{}}, RNode{357, 357, RTip{}, RNode{359, 359, RTip{}, RTip{}}}}

def t3_349() -> RT:
  RNode{365, 365, RNode{363, 363, RTip{}, RTip{}}, RNode{367, 367, RTip{}, RNode{369, 369, RTip{}, RTip{}}}}

def t3_350() -> RT:
  RNode{375, 375, RNode{373, 373, RTip{}, RTip{}}, RNode{378, 378, RTip{}, RNode{380, 380, RTip{}, RTip{}}}}

def t3_351() -> RT:
  RNode{389, 389, RNode{387, 387, RTip{}, RTip{}}, RNode{392, 392, RTip{}, RNode{396, 397, RTip{}, RTip{}}}}

def t3_352() -> RT:
  RNode{409, 411, RNode{405, 405, RTip{}, RTip{}}, RNode{414, 414, RTip{}, RNode{417, 417, RTip{}, RTip{}}}}

def t3_353() -> RT:
  RNode{426, 427, RNode{421, 421, RTip{}, RNode{424, 424, RTip{}, RTip{}}}, RNode{429, 429, RTip{}, RNode{432, 432, RTip{}, RTip{}}}}

def t3_337() -> RT:
  RNode{331, 331, RNode{287, 287, RNode{267, 267, RNode{257, 257, t3_338(), t3_339()}, RNode{277, 277, t3_340(), t3_341()}}, RNode{307, 307, RNode{297, 297, t3_342(), t3_343()}, RNode{318, 318, t3_344(), t3_345()}}}, RNode{371, 371, RNode{351, 351, RNode{341, 341, t3_346(), t3_347()}, RNode{361, 361, t3_348(), t3_349()}}, RNode{402, 402, RNode{382, 384, t3_350(), t3_351()}, RNode{419, 419, t3_352(), t3_353()}}}}

def t3_355() -> RT:
  RNode{441, 442, RNode{438, 438, RTip{}, RTip{}}, RNode{445, 447, RTip{}, RNode{454, 454, RTip{}, RTip{}}}}

def t3_356() -> RT:
  RNode{462, 462, RNode{460, 460, RTip{}, RTip{}}, RNode{464, 464, RTip{}, RNode{466, 466, RTip{}, RTip{}}}}

def t3_357() -> RT:
  RNode{472, 472, RNode{470, 470, RTip{}, RTip{}}, RNode{474, 474, RTip{}, RNode{476, 477, RTip{}, RTip{}}}}

def t3_358() -> RT:
  RNode{483, 483, RNode{481, 481, RTip{}, RTip{}}, RNode{485, 485, RTip{}, RNode{487, 487, RTip{}, RTip{}}}}

def t3_359() -> RT:
  RNode{493, 493, RNode{491, 491, RTip{}, RTip{}}, RNode{495, 496, RTip{}, RNode{499, 499, RTip{}, RTip{}}}}

def t3_360() -> RT:
  RNode{507, 507, RNode{505, 505, RTip{}, RTip{}}, RNode{509, 509, RTip{}, RNode{511, 511, RTip{}, RTip{}}}}

def t3_361() -> RT:
  RNode{517, 517, RNode{515, 515, RTip{}, RTip{}}, RNode{519, 519, RTip{}, RNode{521, 521, RTip{}, RTip{}}}}

def t3_362() -> RT:
  RNode{529, 529, RNode{525, 525, RTip{}, RNode{527, 527, RTip{}, RTip{}}}, RNode{531, 531, RTip{}, RNode{533, 533, RTip{}, RTip{}}}}

def t3_363() -> RT:
  RNode{539, 539, RNode{537, 537, RTip{}, RTip{}}, RNode{541, 541, RTip{}, RNode{543, 543, RTip{}, RTip{}}}}

def t3_364() -> RT:
  RNode{549, 549, RNode{547, 547, RTip{}, RTip{}}, RNode{551, 551, RTip{}, RNode{553, 553, RTip{}, RTip{}}}}

def t3_365() -> RT:
  RNode{559, 559, RNode{557, 557, RTip{}, RTip{}}, RNode{561, 561, RTip{}, RNode{563, 569, RTip{}, RTip{}}}}

def t3_366() -> RT:
  RNode{583, 583, RNode{575, 576, RTip{}, RNode{578, 578, RTip{}, RTip{}}}, RNode{585, 585, RTip{}, RNode{587, 587, RTip{}, RTip{}}}}

def t3_367() -> RT:
  RNode{661, 687, RNode{591, 659, RTip{}, RTip{}}, RNode{881, 881, RTip{}, RNode{883, 883, RTip{}, RTip{}}}}

def t3_368() -> RT:
  RNode{912, 912, RNode{891, 893, RTip{}, RTip{}}, RNode{940, 974, RTip{}, RNode{976, 977, RTip{}, RTip{}}}}

def t3_369() -> RT:
  RNode{987, 987, RNode{985, 985, RTip{}, RTip{}}, RNode{989, 989, RTip{}, RNode{991, 991, RTip{}, RTip{}}}}

def t3_370() -> RT:
  RNode{999, 999, RNode{995, 995, RTip{}, RNode{997, 997, RTip{}, RTip{}}}, RNode{1001, 1001, RTip{}, RNode{1003, 1003, RTip{}, RTip{}}}}

def t3_354() -> RT:
  RNode{535, 535, RNode{489, 489, RNode{468, 468, RNode{457, 457, t3_355(), t3_356()}, RNode{479, 479, t3_357(), t3_358()}}, RNode{513, 513, RNode{501, 501, t3_359(), t3_360()}, RNode{523, 523, t3_361(), t3_362()}}}, RNode{589, 589, RNode{555, 555, RNode{545, 545, t3_363(), t3_364()}, RNode{572, 572, t3_365(), t3_366()}}, RNode{981, 983, RNode{887, 887, t3_367(), t3_368()}, RNode{993, 993, t3_369(), t3_370()}}}}

def t3_372() -> RT:
  RNode{1013, 1013, RNode{1007, 1011, RTip{}, RTip{}}, RNode{1016, 1016, RTip{}, RNode{1019, 1020, RTip{}, RTip{}}}}

def t3_373() -> RT:
  RNode{1123, 1123, RNode{1121, 1121, RTip{}, RTip{}}, RNode{1125, 1125, RTip{}, RNode{1127, 1127, RTip{}, RTip{}}}}

def t3_374() -> RT:
  RNode{1133, 1133, RNode{1131, 1131, RTip{}, RTip{}}, RNode{1135, 1135, RTip{}, RNode{1137, 1137, RTip{}, RTip{}}}}

def t3_375() -> RT:
  RNode{1143, 1143, RNode{1141, 1141, RTip{}, RTip{}}, RNode{1145, 1145, RTip{}, RNode{1147, 1147, RTip{}, RTip{}}}}

def t3_376() -> RT:
  RNode{1153, 1153, RNode{1151, 1151, RTip{}, RTip{}}, RNode{1163, 1163, RTip{}, RNode{1165, 1165, RTip{}, RTip{}}}}

def t3_377() -> RT:
  RNode{1171, 1171, RNode{1169, 1169, RTip{}, RTip{}}, RNode{1173, 1173, RTip{}, RNode{1175, 1175, RTip{}, RTip{}}}}

def t3_378() -> RT:
  RNode{1181, 1181, RNode{1179, 1179, RTip{}, RTip{}}, RNode{1183, 1183, RTip{}, RNode{1185, 1185, RTip{}, RTip{}}}}

def t3_379() -> RT:
  RNode{1193, 1193, RNode{1189, 1189, RTip{}, RNode{1191, 1191, RTip{}, RTip{}}}, RNode{1195, 1195, RTip{}, RNode{1197, 1197, RTip{}, RTip{}}}}

def t3_380() -> RT:
  RNode{1203, 1203, RNode{1201, 1201, RTip{}, RTip{}}, RNode{1205, 1205, RTip{}, RNode{1207, 1207, RTip{}, RTip{}}}}

def t3_381() -> RT:
  RNode{1213, 1213, RNode{1211, 1211, RTip{}, RTip{}}, RNode{1215, 1215, RTip{}, RNode{1218, 1218, RTip{}, RTip{}}}}

def t3_382() -> RT:
  RNode{1224, 1224, RNode{1222, 1222, RTip{}, RTip{}}, RNode{1226, 1226, RTip{}, RNode{1228, 1228, RTip{}, RTip{}}}}

def t3_383() -> RT:
  RNode{1237, 1237, RNode{1233, 1233, RTip{}, RNode{1235, 1235, RTip{}, RTip{}}}, RNode{1239, 1239, RTip{}, RNode{1241, 1241, RTip{}, RTip{}}}}

def t3_384() -> RT:
  RNode{1247, 1247, RNode{1245, 1245, RTip{}, RTip{}}, RNode{1249, 1249, RTip{}, RNode{1251, 1251, RTip{}, RTip{}}}}

def t3_385() -> RT:
  RNode{1257, 1257, RNode{1255, 1255, RTip{}, RTip{}}, RNode{1259, 1259, RTip{}, RNode{1261, 1261, RTip{}, RTip{}}}}

def t3_386() -> RT:
  RNode{1267, 1267, RNode{1265, 1265, RTip{}, RTip{}}, RNode{1269, 1269, RTip{}, RNode{1271, 1271, RTip{}, RTip{}}}}

def t3_387() -> RT:
  RNode{1279, 1279, RNode{1275, 1275, RTip{}, RNode{1277, 1277, RTip{}, RTip{}}}, RNode{1281, 1281, RTip{}, RNode{1283, 1283, RTip{}, RTip{}}}}

def t3_371() -> RT:
  RNode{1199, 1199, RNode{1149, 1149, RNode{1129, 1129, RNode{1072, 1119, t3_372(), t3_373()}, RNode{1139, 1139, t3_374(), t3_375()}}, RNode{1177, 1177, RNode{1167, 1167, t3_376(), t3_377()}, RNode{1187, 1187, t3_378(), t3_379()}}}, RNode{1243, 1243, RNode{1220, 1220, RNode{1209, 1209, t3_380(), t3_381()}, RNode{1230, 1231, t3_382(), t3_383()}}, RNode{1263, 1263, RNode{1253, 1253, t3_384(), t3_385()}, RNode{1273, 1273, t3_386(), t3_387()}}}}

def t3_389() -> RT:
  RNode{1289, 1289, RNode{1287, 1287, RTip{}, RTip{}}, RNode{1291, 1291, RTip{}, RNode{1293, 1293, RTip{}, RTip{}}}}

def t3_390() -> RT:
  RNode{1299, 1299, RNode{1297, 1297, RTip{}, RTip{}}, RNode{1301, 1301, RTip{}, RNode{1303, 1303, RTip{}, RTip{}}}}

def t3_391() -> RT:
  RNode{1309, 1309, RNode{1307, 1307, RTip{}, RTip{}}, RNode{1311, 1311, RTip{}, RNode{1313, 1313, RTip{}, RTip{}}}}

def t3_392() -> RT:
  RNode{1319, 1319, RNode{1317, 1317, RTip{}, RTip{}}, RNode{1321, 1321, RTip{}, RNode{1323, 1323, RTip{}, RTip{}}}}

def t3_393() -> RT:
  RNode{1376, 1416, RNode{1327, 1327, RTip{}, RTip{}}, RNode{4304, 4346, RTip{}, RNode{4349, 4351, RTip{}, RTip{}}}}

def t3_394() -> RT:
  RNode{7306, 7306, RNode{7296, 7304, RTip{}, RTip{}}, RNode{7424, 7467, RTip{}, RNode{7531, 7543, RTip{}, RTip{}}}}

def t3_395() -> RT:
  RNode{7683, 7683, RNode{7681, 7681, RTip{}, RTip{}}, RNode{7685, 7685, RTip{}, RNode{7687, 7687, RTip{}, RTip{}}}}

def t3_396() -> RT:
  RNode{7695, 7695, RNode{7691, 7691, RTip{}, RNode{7693, 7693, RTip{}, RTip{}}}, RNode{7697, 7697, RTip{}, RNode{7699, 7699, RTip{}, RTip{}}}}

def t3_397() -> RT:
  RNode{7705, 7705, RNode{7703, 7703, RTip{}, RTip{}}, RNode{7707, 7707, RTip{}, RNode{7709, 7709, RTip{}, RTip{}}}}

def t3_398() -> RT:
  RNode{7715, 7715, RNode{7713, 7713, RTip{}, RTip{}}, RNode{7717, 7717, RTip{}, RNode{7719, 7719, RTip{}, RTip{}}}}

def t3_399() -> RT:
  RNode{7725, 7725, RNode{7723, 7723, RTip{}, RTip{}}, RNode{7727, 7727, RTip{}, RNode{7729, 7729, RTip{}, RTip{}}}}

def t3_400() -> RT:
  RNode{7737, 7737, RNode{7733, 7733, RTip{}, RNode{7735, 7735, RTip{}, RTip{}}}, RNode{7739, 7739, RTip{}, RNode{7741, 7741, RTip{}, RTip{}}}}

def t3_401() -> RT:
  RNode{7747, 7747, RNode{7745, 7745, RTip{}, RTip{}}, RNode{7749, 7749, RTip{}, RNode{7751, 7751, RTip{}, RTip{}}}}

def t3_402() -> RT:
  RNode{7757, 7757, RNode{7755, 7755, RTip{}, RTip{}}, RNode{7759, 7759, RTip{}, RNode{7761, 7761, RTip{}, RTip{}}}}

def t3_403() -> RT:
  RNode{7767, 7767, RNode{7765, 7765, RTip{}, RTip{}}, RNode{7769, 7769, RTip{}, RNode{7771, 7771, RTip{}, RTip{}}}}

def t3_404() -> RT:
  RNode{7779, 7779, RNode{7775, 7775, RTip{}, RNode{7777, 7777, RTip{}, RTip{}}}, RNode{7781, 7781, RTip{}, RNode{7783, 7783, RTip{}, RTip{}}}}

def t3_388() -> RT:
  RNode{7701, 7701, RNode{1325, 1325, RNode{1305, 1305, RNode{1295, 1295, t3_389(), t3_390()}, RNode{1315, 1315, t3_391(), t3_392()}}, RNode{7545, 7578, RNode{5112, 5117, t3_393(), t3_394()}, RNode{7689, 7689, t3_395(), t3_396()}}}, RNode{7743, 7743, RNode{7721, 7721, RNode{7711, 7711, t3_397(), t3_398()}, RNode{7731, 7731, t3_399(), t3_400()}}, RNode{7763, 7763, RNode{7753, 7753, t3_401(), t3_402()}, RNode{7773, 7773, t3_403(), t3_404()}}}}

def t3_406() -> RT:
  RNode{7789, 7789, RNode{7787, 7787, RTip{}, RTip{}}, RNode{7791, 7791, RTip{}, RNode{7793, 7793, RTip{}, RTip{}}}}

def t3_407() -> RT:
  RNode{7799, 7799, RNode{7797, 7797, RTip{}, RTip{}}, RNode{7801, 7801, RTip{}, RNode{7803, 7803, RTip{}, RTip{}}}}

def t3_408() -> RT:
  RNode{7809, 7809, RNode{7807, 7807, RTip{}, RTip{}}, RNode{7811, 7811, RTip{}, RNode{7813, 7813, RTip{}, RTip{}}}}

def t3_409() -> RT:
  RNode{7819, 7819, RNode{7817, 7817, RTip{}, RTip{}}, RNode{7821, 7821, RTip{}, RNode{7823, 7823, RTip{}, RTip{}}}}

def t3_410() -> RT:
  RNode{7829, 7837, RNode{7827, 7827, RTip{}, RTip{}}, RNode{7839, 7839, RTip{}, RNode{7841, 7841, RTip{}, RTip{}}}}

def t3_411() -> RT:
  RNode{7847, 7847, RNode{7845, 7845, RTip{}, RTip{}}, RNode{7849, 7849, RTip{}, RNode{7851, 7851, RTip{}, RTip{}}}}

def t3_412() -> RT:
  RNode{7857, 7857, RNode{7855, 7855, RTip{}, RTip{}}, RNode{7859, 7859, RTip{}, RNode{7861, 7861, RTip{}, RTip{}}}}

def t3_413() -> RT:
  RNode{7869, 7869, RNode{7865, 7865, RTip{}, RNode{7867, 7867, RTip{}, RTip{}}}, RNode{7871, 7871, RTip{}, RNode{7873, 7873, RTip{}, RTip{}}}}

def t3_414() -> RT:
  RNode{7879, 7879, RNode{7877, 7877, RTip{}, RTip{}}, RNode{7881, 7881, RTip{}, RNode{7883, 7883, RTip{}, RTip{}}}}

def t3_415() -> RT:
  RNode{7889, 7889, RNode{7887, 7887, RTip{}, RTip{}}, RNode{7891, 7891, RTip{}, RNode{7893, 7893, RTip{}, RTip{}}}}

def t3_416() -> RT:
  RNode{7899, 7899, RNode{7897, 7897, RTip{}, RTip{}}, RNode{7901, 7901, RTip{}, RNode{7903, 7903, RTip{}, RTip{}}}}

def t3_417() -> RT:
  RNode{7911, 7911, RNode{7907, 7907, RTip{}, RNode{7909, 7909, RTip{}, RTip{}}}, RNode{7913, 7913, RTip{}, RNode{7915, 7915, RTip{}, RTip{}}}}

def t3_418() -> RT:
  RNode{7921, 7921, RNode{7919, 7919, RTip{}, RTip{}}, RNode{7923, 7923, RTip{}, RNode{7925, 7925, RTip{}, RTip{}}}}

def t3_419() -> RT:
  RNode{7931, 7931, RNode{7929, 7929, RTip{}, RTip{}}, RNode{7933, 7933, RTip{}, RNode{7935, 7943, RTip{}, RTip{}}}}

def t3_420() -> RT:
  RNode{7984, 7991, RNode{7968, 7975, RTip{}, RTip{}}, RNode{8000, 8005, RTip{}, RNode{8016, 8023, RTip{}, RTip{}}}}

def t3_421() -> RT:
  RNode{8080, 8087, RNode{8048, 8061, RTip{}, RNode{8064, 8071, RTip{}, RTip{}}}, RNode{8096, 8103, RTip{}, RNode{8112, 8116, RTip{}, RTip{}}}}

def t3_405() -> RT:
  RNode{7875, 7875, RNode{7825, 7825, RNode{7805, 7805, RNode{7795, 7795, t3_406(), t3_407()}, RNode{7815, 7815, t3_408(), t3_409()}}, RNode{7853, 7853, RNode{7843, 7843, t3_410(), t3_411()}, RNode{7863, 7863, t3_412(), t3_413()}}}, RNode{7917, 7917, RNode{7895, 7895, RNode{7885, 7885, t3_414(), t3_415()}, RNode{7905, 7905, t3_416(), t3_417()}}, RNode{7952, 7957, RNode{7927, 7927, t3_418(), t3_419()}, RNode{8032, 8039, t3_420(), t3_421()}}}}

def t3_423() -> RT:
  RNode{8130, 8132, RNode{8126, 8126, RTip{}, RTip{}}, RNode{8134, 8135, RTip{}, RNode{8144, 8147, RTip{}, RTip{}}}}

def t3_424() -> RT:
  RNode{8178, 8180, RNode{8160, 8167, RTip{}, RTip{}}, RNode{8182, 8183, RTip{}, RNode{8458, 8458, RTip{}, RTip{}}}}

def t3_425() -> RT:
  RNode{8495, 8495, RNode{8467, 8467, RTip{}, RTip{}}, RNode{8500, 8500, RTip{}, RNode{8505, 8505, RTip{}, RTip{}}}}

def t3_426() -> RT:
  RNode{8526, 8526, RNode{8518, 8521, RTip{}, RTip{}}, RNode{8580, 8580, RTip{}, RNode{11312, 11359, RTip{}, RTip{}}}}

def t3_427() -> RT:
  RNode{11368, 11368, RNode{11365, 11366, RTip{}, RTip{}}, RNode{11370, 11370, RTip{}, RNode{11372, 11372, RTip{}, RTip{}}}}

def t3_428() -> RT:
  RNode{11382, 11387, RNode{11379, 11380, RTip{}, RTip{}}, RNode{11393, 11393, RTip{}, RNode{11395, 11395, RTip{}, RTip{}}}}

def t3_429() -> RT:
  RNode{11401, 11401, RNode{11399, 11399, RTip{}, RTip{}}, RNode{11403, 11403, RTip{}, RNode{11405, 11405, RTip{}, RTip{}}}}

def t3_430() -> RT:
  RNode{11413, 11413, RNode{11409, 11409, RTip{}, RNode{11411, 11411, RTip{}, RTip{}}}, RNode{11415, 11415, RTip{}, RNode{11417, 11417, RTip{}, RTip{}}}}

def t3_431() -> RT:
  RNode{11423, 11423, RNode{11421, 11421, RTip{}, RTip{}}, RNode{11425, 11425, RTip{}, RNode{11427, 11427, RTip{}, RTip{}}}}

def t3_432() -> RT:
  RNode{11433, 11433, RNode{11431, 11431, RTip{}, RTip{}}, RNode{11435, 11435, RTip{}, RNode{11437, 11437, RTip{}, RTip{}}}}

def t3_433() -> RT:
  RNode{11443, 11443, RNode{11441, 11441, RTip{}, RTip{}}, RNode{11445, 11445, RTip{}, RNode{11447, 11447, RTip{}, RTip{}}}}

def t3_434() -> RT:
  RNode{11455, 11455, RNode{11451, 11451, RTip{}, RNode{11453, 11453, RTip{}, RTip{}}}, RNode{11457, 11457, RTip{}, RNode{11459, 11459, RTip{}, RTip{}}}}

def t3_435() -> RT:
  RNode{11465, 11465, RNode{11463, 11463, RTip{}, RTip{}}, RNode{11467, 11467, RTip{}, RNode{11469, 11469, RTip{}, RTip{}}}}

def t3_436() -> RT:
  RNode{11475, 11475, RNode{11473, 11473, RTip{}, RTip{}}, RNode{11477, 11477, RTip{}, RNode{11479, 11479, RTip{}, RTip{}}}}

def t3_437() -> RT:
  RNode{11485, 11485, RNode{11483, 11483, RTip{}, RTip{}}, RNode{11487, 11487, RTip{}, RNode{11489, 11489, RTip{}, RTip{}}}}

def t3_438() -> RT:
  RNode{11507, 11507, RNode{11500, 11500, RTip{}, RNode{11502, 11502, RTip{}, RTip{}}}, RNode{11520, 11557, RTip{}, RNode{11559, 11559, RTip{}, RTip{}}}}

def t3_422() -> RT:
  RNode{11419, 11419, RNode{11361, 11361, RNode{8462, 8463, RNode{8150, 8151, t3_423(), t3_424()}, RNode{8508, 8509, t3_425(), t3_426()}}, RNode{11397, 11397, RNode{11377, 11377, t3_427(), t3_428()}, RNode{11407, 11407, t3_429(), t3_430()}}}, RNode{11461, 11461, RNode{11439, 11439, RNode{11429, 11429, t3_431(), t3_432()}, RNode{11449, 11449, t3_433(), t3_434()}}, RNode{11481, 11481, RNode{11471, 11471, t3_435(), t3_436()}, RNode{11491, 11492, t3_437(), t3_438()}}}}

def t3_440() -> RT:
  RNode{42563, 42563, RNode{42561, 42561, RTip{}, RTip{}}, RNode{42565, 42565, RTip{}, RNode{42567, 42567, RTip{}, RTip{}}}}

def t3_441() -> RT:
  RNode{42573, 42573, RNode{42571, 42571, RTip{}, RTip{}}, RNode{42575, 42575, RTip{}, RNode{42577, 42577, RTip{}, RTip{}}}}

def t3_442() -> RT:
  RNode{42583, 42583, RNode{42581, 42581, RTip{}, RTip{}}, RNode{42585, 42585, RTip{}, RNode{42587, 42587, RTip{}, RTip{}}}}

def t3_443() -> RT:
  RNode{42593, 42593, RNode{42591, 42591, RTip{}, RTip{}}, RNode{42595, 42595, RTip{}, RNode{42597, 42597, RTip{}, RTip{}}}}

def t3_444() -> RT:
  RNode{42603, 42603, RNode{42601, 42601, RTip{}, RTip{}}, RNode{42605, 42605, RTip{}, RNode{42625, 42625, RTip{}, RTip{}}}}

def t3_445() -> RT:
  RNode{42631, 42631, RNode{42629, 42629, RTip{}, RTip{}}, RNode{42633, 42633, RTip{}, RNode{42635, 42635, RTip{}, RTip{}}}}

def t3_446() -> RT:
  RNode{42641, 42641, RNode{42639, 42639, RTip{}, RTip{}}, RNode{42643, 42643, RTip{}, RNode{42645, 42645, RTip{}, RTip{}}}}

def t3_447() -> RT:
  RNode{42787, 42787, RNode{42649, 42649, RTip{}, RNode{42651, 42651, RTip{}, RTip{}}}, RNode{42789, 42789, RTip{}, RNode{42791, 42791, RTip{}, RTip{}}}}

def t3_448() -> RT:
  RNode{42797, 42797, RNode{42795, 42795, RTip{}, RTip{}}, RNode{42799, 42801, RTip{}, RNode{42803, 42803, RTip{}, RTip{}}}}

def t3_449() -> RT:
  RNode{42809, 42809, RNode{42807, 42807, RTip{}, RTip{}}, RNode{42811, 42811, RTip{}, RNode{42813, 42813, RTip{}, RTip{}}}}

def t3_450() -> RT:
  RNode{42819, 42819, RNode{42817, 42817, RTip{}, RTip{}}, RNode{42821, 42821, RTip{}, RNode{42823, 42823, RTip{}, RTip{}}}}

def t3_451() -> RT:
  RNode{42831, 42831, RNode{42827, 42827, RTip{}, RNode{42829, 42829, RTip{}, RTip{}}}, RNode{42833, 42833, RTip{}, RNode{42835, 42835, RTip{}, RTip{}}}}

def t3_452() -> RT:
  RNode{42841, 42841, RNode{42839, 42839, RTip{}, RTip{}}, RNode{42843, 42843, RTip{}, RNode{42845, 42845, RTip{}, RTip{}}}}

def t3_453() -> RT:
  RNode{42851, 42851, RNode{42849, 42849, RTip{}, RTip{}}, RNode{42853, 42853, RTip{}, RNode{42855, 42855, RTip{}, RTip{}}}}

def t3_454() -> RT:
  RNode{42861, 42861, RNode{42859, 42859, RTip{}, RTip{}}, RNode{42863, 42863, RTip{}, RNode{42865, 42872, RTip{}, RTip{}}}}

def t3_455() -> RT:
  RNode{42881, 42881, RNode{42876, 42876, RTip{}, RNode{42879, 42879, RTip{}, RTip{}}}, RNode{42883, 42883, RTip{}, RNode{42885, 42885, RTip{}, RTip{}}}}

def t3_439() -> RT:
  RNode{42793, 42793, RNode{42599, 42599, RNode{42579, 42579, RNode{42569, 42569, t3_440(), t3_441()}, RNode{42589, 42589, t3_442(), t3_443()}}, RNode{42637, 42637, RNode{42627, 42627, t3_444(), t3_445()}, RNode{42647, 42647, t3_446(), t3_447()}}}, RNode{42837, 42837, RNode{42815, 42815, RNode{42805, 42805, t3_448(), t3_449()}, RNode{42825, 42825, t3_450(), t3_451()}}, RNode{42857, 42857, RNode{42847, 42847, t3_452(), t3_453()}, RNode{42874, 42874, t3_454(), t3_455()}}}}

def t3_457() -> RT:
  RNode{42894, 42894, RNode{42892, 42892, RTip{}, RTip{}}, RNode{42897, 42897, RTip{}, RNode{42899, 42901, RTip{}, RTip{}}}}

def t3_458() -> RT:
  RNode{42907, 42907, RNode{42905, 42905, RTip{}, RTip{}}, RNode{42909, 42909, RTip{}, RNode{42911, 42911, RTip{}, RTip{}}}}

def t3_459() -> RT:
  RNode{42917, 42917, RNode{42915, 42915, RTip{}, RTip{}}, RNode{42919, 42919, RTip{}, RNode{42921, 42921, RTip{}, RTip{}}}}

def t3_460() -> RT:
  RNode{42935, 42935, RNode{42933, 42933, RTip{}, RTip{}}, RNode{42937, 42937, RTip{}, RNode{42939, 42939, RTip{}, RTip{}}}}

def t3_461() -> RT:
  RNode{42945, 42945, RNode{42943, 42943, RTip{}, RTip{}}, RNode{42947, 42947, RTip{}, RNode{42952, 42952, RTip{}, RTip{}}}}

def t3_462() -> RT:
  RNode{42961, 42961, RNode{42957, 42957, RTip{}, RTip{}}, RNode{42963, 42963, RTip{}, RNode{42965, 42965, RTip{}, RTip{}}}}

def t3_463() -> RT:
  RNode{42971, 42971, RNode{42969, 42969, RTip{}, RTip{}}, RNode{42998, 42998, RTip{}, RNode{43002, 43002, RTip{}, RTip{}}}}

def t3_464() -> RT:
  RNode{64256, 64262, RNode{43872, 43880, RTip{}, RNode{43888, 43967, RTip{}, RTip{}}}, RNode{64275, 64279, RTip{}, RNode{65345, 65370, RTip{}, RTip{}}}}

def t3_465() -> RT:
  RNode{66967, 66977, RNode{66776, 66811, RTip{}, RTip{}}, RNode{66979, 66993, RTip{}, RNode{66995, 67001, RTip{}, RTip{}}}}

def t3_466() -> RT:
  RNode{68976, 68997, RNode{68800, 68850, RTip{}, RTip{}}, RNode{71872, 71903, RTip{}, RNode{93792, 93823, RTip{}, RTip{}}}}

def t3_467() -> RT:
  RNode{119894, 119911, RNode{119886, 119892, RTip{}, RTip{}}, RNode{119938, 119963, RTip{}, RNode{119990, 119993, RTip{}, RTip{}}}}

def t3_468() -> RT:
  RNode{120042, 120067, RNode{119997, 120003, RTip{}, RNode{120005, 120015, RTip{}, RTip{}}}, RNode{120094, 120119, RTip{}, RNode{120146, 120171, RTip{}, RTip{}}}}

def t3_469() -> RT:
  RNode{120302, 120327, RNode{120250, 120275, RTip{}, RTip{}}, RNode{120354, 120379, RTip{}, RNode{120406, 120431, RTip{}, RTip{}}}}

def t3_470() -> RT:
  RNode{120540, 120545, RNode{120514, 120538, RTip{}, RTip{}}, RNode{120572, 120596, RTip{}, RNode{120598, 120603, RTip{}, RTip{}}}}

def t3_471() -> RT:
  RNode{120688, 120712, RNode{120656, 120661, RTip{}, RTip{}}, RNode{120714, 120719, RTip{}, RNode{120746, 120770, RTip{}, RTip{}}}}

def t3_472() -> RT:
  RNode{122635, 122654, RNode{120779, 120779, RTip{}, RNode{122624, 122633, RTip{}, RTip{}}}, RNode{122661, 122666, RTip{}, RNode{125218, 125251, RTip{}, RTip{}}}}

def t3_456() -> RT:
  RNode{66600, 66639, RNode{42941, 42941, RNode{42913, 42913, RNode{42903, 42903, t3_457(), t3_458()}, RNode{42927, 42927, t3_459(), t3_460()}}, RNode{42967, 42967, RNode{42954, 42954, t3_461(), t3_462()}, RNode{43824, 43866, t3_463(), t3_464()}}}, RNode{120198, 120223, RNode{119834, 119859, RNode{67003, 67004, t3_465(), t3_466()}, RNode{119995, 119995, t3_467(), t3_468()}}, RNode{120630, 120654, RNode{120458, 120485, t3_469(), t3_470()}, RNode{120772, 120777, t3_471(), t3_472()}}}}

def t3() -> RT:
  RNode{7785, 7785, RNode{1005, 1005, RNode{436, 436, t3_337(), t3_354()}, RNode{1285, 1285, t3_371(), t3_388()}}, RNode{11565, 11565, RNode{8118, 8119, t3_405(), t3_422()}, RNode{42887, 42887, t3_439(), t3_456()}}}

def t3io_474() -> RT:
  RNode{444, 447, RTip{}, RTip{}}

def t3io_475() -> RT:
  RNode{904, 906, RTip{}, RTip{}}

def t3io_473() -> RT:
  RNode{452, 659, RNode{192, 214, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{181, 181, RTip{}, RTip{}}}, RNode{248, 303, RNode{216, 246, RTip{}, RTip{}}, RNode{305, 442, RTip{}, t3io_474()}}}, RNode{886, 887, RNode{837, 837, RNode{661, 687, RTip{}, RTip{}}, RNode{880, 883, RTip{}, RTip{}}}, RNode{895, 895, RNode{891, 893, RTip{}, RTip{}}, RNode{902, 902, RTip{}, t3io_475()}}}}

def t3io_477() -> RT:
  RNode{4256, 4293, RTip{}, RTip{}}

def t3io_478() -> RT:
  RNode{7357, 7359, RTip{}, RTip{}}

def t3io_476() -> RT:
  RNode{4295, 4295, RNode{1015, 1153, RNode{931, 977, RNode{910, 929, RTip{}, RTip{}}, RNode{981, 1013, RTip{}, RTip{}}}, RNode{1329, 1366, RNode{1162, 1327, RTip{}, RTip{}}, RNode{1376, 1416, RTip{}, t3io_477()}}}, RNode{5024, 5109, RNode{4304, 4346, RNode{4301, 4301, RTip{}, RTip{}}, RNode{4349, 4351, RTip{}, RTip{}}}, RNode{7296, 7306, RNode{5112, 5117, RTip{}, RTip{}}, RNode{7312, 7354, RTip{}, t3io_478()}}}}

def t3io_480() -> RT:
  RNode{8025, 8025, RTip{}, RTip{}}

def t3io_481() -> RT:
  RNode{8144, 8147, RTip{}, RTip{}}

def t3io_479() -> RT:
  RNode{8027, 8027, RNode{7960, 7965, RNode{7545, 7578, RNode{7531, 7543, RTip{}, RTip{}}, RNode{7680, 7957, RTip{}, RTip{}}}, RNode{8008, 8013, RNode{7968, 8005, RTip{}, RTip{}}, RNode{8016, 8023, RTip{}, t3io_480()}}}, RNode{8118, 8124, RNode{8031, 8061, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8064, 8116, RTip{}, RTip{}}}, RNode{8130, 8132, RNode{8126, 8126, RTip{}, RTip{}}, RNode{8134, 8140, RTip{}, t3io_481()}}}}

def t3io_483() -> RT:
  RNode{8490, 8491, RTip{}, RTip{}}

def t3io_484() -> RT:
  RNode{11264, 11387, RTip{}, RTip{}}

def t3io_482() -> RT:
  RNode{8495, 8495, RNode{8458, 8458, RNode{8178, 8180, RNode{8160, 8172, RTip{}, RTip{}}, RNode{8182, 8188, RTip{}, RTip{}}}, RNode{8467, 8467, RNode{8462, 8463, RTip{}, RTip{}}, RNode{8486, 8486, RTip{}, t3io_483()}}}, RNode{8508, 8509, RNode{8500, 8500, RNode{8498, 8498, RTip{}, RTip{}}, RNode{8505, 8505, RTip{}, RTip{}}}, RNode{8526, 8526, RNode{8518, 8521, RTip{}, RTip{}}, RNode{8579, 8580, RTip{}, t3io_484()}}}}

def t3io_486() -> RT:
  RNode{42786, 42863, RTip{}, RTip{}}

def t3io_487() -> RT:
  RNode{43824, 43866, RTip{}, RTip{}}

def t3io_485() -> RT:
  RNode{42865, 42887, RNode{11559, 11559, RNode{11506, 11507, RNode{11499, 11502, RTip{}, RTip{}}, RNode{11520, 11557, RTip{}, RTip{}}}, RNode{42560, 42605, RNode{11565, 11565, RTip{}, RTip{}}, RNode{42624, 42651, RTip{}, t3io_486()}}}, RNode{42963, 42963, RNode{42896, 42957, RNode{42891, 42894, RTip{}, RTip{}}, RNode{42960, 42961, RTip{}, RTip{}}}, RNode{42997, 42998, RNode{42965, 42972, RTip{}, RTip{}}, RNode{43002, 43002, RTip{}, t3io_487()}}}}

def t3io_489() -> RT:
  RNode{66776, 66811, RTip{}, RTip{}}

def t3io_490() -> RT:
  RNode{68736, 68786, RTip{}, RTip{}}

def t3io_488() -> RT:
  RNode{66928, 66938, RNode{65313, 65338, RNode{64256, 64262, RNode{43888, 43967, RTip{}, RTip{}}, RNode{64275, 64279, RTip{}, RTip{}}}, RNode{66560, 66639, RNode{65345, 65370, RTip{}, RTip{}}, RNode{66736, 66771, RTip{}, t3io_489()}}}, RNode{66967, 66977, RNode{66956, 66962, RNode{66940, 66954, RTip{}, RTip{}}, RNode{66964, 66965, RTip{}, RTip{}}}, RNode{66995, 67001, RNode{66979, 66993, RTip{}, RTip{}}, RNode{67003, 67004, RTip{}, t3io_490()}}}}

def t3io_492() -> RT:
  RNode{119938, 119963, RTip{}, RTip{}}

def t3io_493() -> RT:
  RNode{120250, 120275, RTip{}, RTip{}}

def t3io_491() -> RT:
  RNode{119990, 119993, RNode{93760, 93823, RNode{68976, 68997, RNode{68944, 68965, RTip{}, RTip{}}, RNode{71840, 71903, RTip{}, RTip{}}}, RNode{119886, 119892, RNode{119834, 119859, RTip{}, RTip{}}, RNode{119894, 119911, RTip{}, t3io_492()}}}, RNode{120042, 120067, RNode{119997, 120003, RNode{119995, 119995, RTip{}, RTip{}}, RNode{120005, 120015, RTip{}, RTip{}}}, RNode{120146, 120171, RNode{120094, 120119, RTip{}, RTip{}}, RNode{120198, 120223, RTip{}, t3io_493()}}}}

def t3io_495() -> RT:
  RNode{120630, 120654, RTip{}, RTip{}}

def t3io_496() -> RT:
  RNode{120772, 120777, RTip{}, RTip{}}

def t3io_497() -> RT:
  RNode{125184, 125251, RTip{}, RTip{}}

def t3io_494() -> RT:
  RNode{120656, 120661, RNode{120514, 120538, RNode{120406, 120431, RNode{120354, 120379, RTip{}, RTip{}}, RNode{120458, 120485, RTip{}, RTip{}}}, RNode{120572, 120596, RNode{120540, 120545, RTip{}, RTip{}}, RNode{120598, 120603, RTip{}, t3io_495()}}}, RNode{120779, 120779, RNode{120714, 120719, RNode{120688, 120712, RTip{}, RTip{}}, RNode{120746, 120770, RTip{}, t3io_496()}}, RNode{122635, 122654, RNode{122624, 122633, RTip{}, RTip{}}, RNode{122661, 122666, RTip{}, t3io_497()}}}}

def t3io() -> RT:
  RNode{11390, 11492, RNode{7424, 7467, RNode{908, 908, t3io_473(), t3io_476()}, RNode{8150, 8155, t3io_479(), t3io_482()}}, RNode{68800, 68850, RNode{43872, 43880, t3io_485(), t3io_488()}, RNode{120302, 120327, t3io_491(), t3io_494()}}}

def t3no_498() -> RT:
  RNode{443, 445, RNode{313, 328, RNode{0, 304, RTip{}, RNode{306, 311, RTip{}, RTip{}}}, RNode{398, 425, RNode{330, 396, RTip{}, RTip{}}, RNode{428, 441, RTip{}, RTip{}}}}, RNode{546, 563, RNode{447, 495, RTip{}, RNode{497, 544, RTip{}, RTip{}}}, RNode{598, 599, RNode{570, 596, RTip{}, RTip{}}, RNode{601, 601, RTip{}, RTip{}}}}}

def t3no_499() -> RT:
  RNode{637, 637, RNode{616, 620, RNode{608, 609, RTip{}, RNode{611, 614, RTip{}, RTip{}}}, RNode{625, 626, RNode{623, 623, RTip{}, RTip{}}, RNode{629, 629, RTip{}, RTip{}}}}, RNode{647, 652, RNode{640, 640, RTip{}, RNode{642, 643, RTip{}, RTip{}}}, RNode{660, 660, RNode{658, 658, RTip{}, RTip{}}, RNode{669, 670, RTip{}, RTip{}}}}}

def t3no_500() -> RT:
  RNode{7544, 7545, RNode{1021, 1375, RNode{913, 943, RTip{}, RNode{945, 1019, RTip{}, RTip{}}}, RNode{1417, 7423, RNode{1377, 1414, RTip{}, RTip{}}, RNode{7468, 7530, RTip{}, RTip{}}}}, RNode{7579, 7829, RNode{7549, 7549, RTip{}, RNode{7566, 7566, RTip{}, RTip{}}}, RNode{7838, 7838, RNode{7835, 7835, RTip{}, RTip{}}, RNode{7840, 8015, RTip{}, RTip{}}}}}

def t3no_501() -> RT:
  RNode{8131, 8131, RNode{8023, 8113, RNode{8019, 8019, RTip{}, RNode{8021, 8021, RTip{}, RTip{}}}, RNode{8117, 8117, RNode{8115, 8115, RTip{}, RTip{}}, RNode{8120, 8129, RTip{}, RTip{}}}}, RNode{8152, 8161, RNode{8136, 8145, RNode{8133, 8133, RTip{}, RTip{}}, RNode{8148, 8149, RTip{}, RTip{}}}, RNode{8168, 8177, RNode{8165, 8165, RTip{}, RTip{}}, RNode{8179, 8179, RTip{}, RTip{}}}}}

def t3no_502() -> RT:
  RNode{8506, 8507, RNode{8464, 8466, RNode{8184, 8457, RTip{}, RNode{8459, 8461, RTip{}, RTip{}}}, RNode{8496, 8499, RNode{8468, 8494, RTip{}, RTip{}}, RNode{8501, 8504, RTip{}, RTip{}}}}, RNode{11378, 11379, RNode{8510, 8517, RTip{}, RNode{8522, 11376, RTip{}, RTip{}}}, RNode{11388, 11491, RNode{11381, 11382, RTip{}, RTip{}}, RNode{11493, 42799, RTip{}, RTip{}}}}}

def t3no_503() -> RT:
  RNode{43003, 43823, RNode{42902, 42926, RNode{42873, 42893, RTip{}, RNode{42895, 42900, RTip{}, RTip{}}}, RNode{42964, 42964, RNode{42928, 42962, RTip{}, RTip{}}, RNode{42966, 43001, RTip{}, RTip{}}}}, RNode{64263, 64274, RNode{43867, 43871, RNode{43859, 43859, RTip{}, RTip{}}, RNode{43881, 64255, RTip{}, RTip{}}}, RNode{119860, 119885, RNode{64280, 119833, RTip{}, RTip{}}, RNode{119893, 119893, RTip{}, RTip{}}}}}

def t3no_504() -> RT:
  RNode{120120, 120145, RNode{119996, 119996, RNode{119964, 119989, RTip{}, RNode{119994, 119994, RTip{}, RTip{}}}, RNode{120016, 120041, RNode{120004, 120004, RTip{}, RTip{}}, RNode{120068, 120093, RTip{}, RTip{}}}}, RNode{120276, 120301, RNode{120172, 120197, RTip{}, RNode{120224, 120249, RTip{}, RTip{}}}, RNode{120380, 120405, RNode{120328, 120353, RTip{}, RTip{}}, RNode{120432, 120457, RTip{}, RTip{}}}}}

def t3no_505() -> RT:
  RNode{120713, 120713, RNode{120597, 120597, RNode{120539, 120539, RTip{}, RNode{120546, 120571, RTip{}, RTip{}}}, RNode{120655, 120655, RNode{120604, 120629, RTip{}, RTip{}}, RNode{120662, 120687, RTip{}, RTip{}}}}, RNode{120780, 122623, RNode{120771, 120771, RNode{120720, 120745, RTip{}, RTip{}}, RNode{120778, 120778, RTip{}, RTip{}}}, RNode{122655, 122660, RNode{122634, 122634, RTip{}, RTip{}}, RNode{122667, 1114111, RTip{}, RTip{}}}}}

def t3no() -> RT:
  RNode{8181, 8181, RNode{688, 911, RNode{603, 604, t3no_498(), t3no_499()}, RNode{8017, 8017, t3no_500(), t3no_501()}}, RNode{119912, 119937, RNode{42802, 42864, t3no_502(), t3no_503()}, RNode{120486, 120513, t3no_504(), t3no_505()}}}

def up_3(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t3(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t3io(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t3no(), False{}, RTip{}, RTip{}}

# \p{Lt}: 10 ranges
def t4_506() -> RT:
  RNode{498, 498, RTip{}, RTip{}}

def t4_507() -> RT:
  RNode{8104, 8111, RTip{}, RTip{}}

def t4_508() -> RT:
  RNode{8188, 8188, RTip{}, RTip{}}

def t4() -> RT:
  RNode{8072, 8079, RNode{456, 456, RNode{453, 453, RTip{}, RTip{}}, RNode{459, 459, RTip{}, t4_506()}}, RNode{8124, 8124, RNode{8088, 8095, RTip{}, t4_507()}, RNode{8140, 8140, RTip{}, t4_508()}}}

def t4io_509() -> RT:
  RNode{8115, 8115, RTip{}, RTip{}}

def t4io_510() -> RT:
  RNode{8188, 8188, RTip{}, RTip{}}

def t4io() -> RT:
  RNode{8124, 8124, RNode{497, 499, RNode{452, 460, RTip{}, RTip{}}, RNode{8064, 8111, RTip{}, t4io_509()}}, RNode{8140, 8140, RNode{8131, 8131, RTip{}, RTip{}}, RNode{8179, 8179, RTip{}, t4io_510()}}}

def t4no() -> RT:
  RNode{0, 1114111, RTip{}, RTip{}}

def up_4(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t4(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t4io(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t4no(), False{}, RTip{}, RTip{}}

# \p{LC}: 145 ranges
def t5_512() -> RT:
  RNode{452, 659, RTip{}, RTip{}}

def t5_513() -> RT:
  RNode{910, 929, RTip{}, RTip{}}

def t5_511() -> RT:
  RNode{661, 687, RNode{192, 214, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{181, 181, RTip{}, RTip{}}}, RNode{248, 442, RNode{216, 246, RTip{}, RTip{}}, RNode{444, 447, RTip{}, t5_512()}}}, RNode{895, 895, RNode{886, 887, RNode{880, 883, RTip{}, RTip{}}, RNode{891, 893, RTip{}, RTip{}}}, RNode{904, 906, RNode{902, 902, RTip{}, RTip{}}, RNode{908, 908, RTip{}, t5_513()}}}}

def t5_515() -> RT:
  RNode{4304, 4346, RTip{}, RTip{}}

def t5_516() -> RT:
  RNode{7545, 7578, RTip{}, RTip{}}

def t5_514() -> RT:
  RNode{4349, 4351, RNode{1376, 1416, RNode{1162, 1327, RNode{1015, 1153, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, RTip{}}}, RNode{4295, 4295, RNode{4256, 4293, RTip{}, RTip{}}, RNode{4301, 4301, RTip{}, t5_515()}}}, RNode{7312, 7354, RNode{5112, 5117, RNode{5024, 5109, RTip{}, RTip{}}, RNode{7296, 7306, RTip{}, RTip{}}}, RNode{7424, 7467, RNode{7357, 7359, RTip{}, RTip{}}, RNode{7531, 7543, RTip{}, t5_516()}}}}

def t5_518() -> RT:
  RNode{8031, 8061, RTip{}, RTip{}}

def t5_519() -> RT:
  RNode{8178, 8180, RTip{}, RTip{}}

def t5_517() -> RT:
  RNode{8064, 8116, RNode{8016, 8023, RNode{7968, 8005, RNode{7960, 7965, RTip{}, RTip{}}, RNode{8008, 8013, RTip{}, RTip{}}}, RNode{8027, 8027, RNode{8025, 8025, RTip{}, RTip{}}, RNode{8029, 8029, RTip{}, t5_518()}}}, RNode{8134, 8140, RNode{8126, 8126, RNode{8118, 8124, RTip{}, RTip{}}, RNode{8130, 8132, RTip{}, RTip{}}}, RNode{8150, 8155, RNode{8144, 8147, RTip{}, RTip{}}, RNode{8160, 8172, RTip{}, t5_519()}}}}

def t5_521() -> RT:
  RNode{8488, 8488, RTip{}, RTip{}}

def t5_522() -> RT:
  RNode{8517, 8521, RTip{}, RTip{}}

def t5_523() -> RT:
  RNode{11499, 11502, RTip{}, RTip{}}

def t5_520() -> RT:
  RNode{8490, 8493, RNode{8469, 8469, RNode{8455, 8455, RNode{8450, 8450, RTip{}, RTip{}}, RNode{8458, 8467, RTip{}, RTip{}}}, RNode{8484, 8484, RNode{8473, 8477, RTip{}, RTip{}}, RNode{8486, 8486, RTip{}, t5_521()}}}, RNode{8526, 8526, RNode{8505, 8505, RNode{8495, 8500, RTip{}, RTip{}}, RNode{8508, 8511, RTip{}, t5_522()}}, RNode{11264, 11387, RNode{8579, 8580, RTip{}, RTip{}}, RNode{11390, 11492, RTip{}, t5_523()}}}}

def t5_525() -> RT:
  RNode{42891, 42894, RTip{}, RTip{}}

def t5_526() -> RT:
  RNode{43888, 43967, RTip{}, RTip{}}

def t5_524() -> RT:
  RNode{42896, 42957, RNode{42560, 42605, RNode{11559, 11559, RNode{11520, 11557, RTip{}, RTip{}}, RNode{11565, 11565, RTip{}, RTip{}}}, RNode{42786, 42863, RNode{42624, 42651, RTip{}, RTip{}}, RNode{42865, 42887, RTip{}, t5_525()}}}, RNode{42997, 42998, RNode{42963, 42963, RNode{42960, 42961, RTip{}, RTip{}}, RNode{42965, 42972, RTip{}, RTip{}}}, RNode{43824, 43866, RNode{43002, 43002, RTip{}, RTip{}}, RNode{43872, 43880, RTip{}, t5_526()}}}}

def t5_528() -> RT:
  RNode{66940, 66954, RTip{}, RTip{}}

def t5_529() -> RT:
  RNode{68944, 68965, RTip{}, RTip{}}

def t5_527() -> RT:
  RNode{66956, 66962, RNode{66560, 66639, RNode{65313, 65338, RNode{64275, 64279, RTip{}, RTip{}}, RNode{65345, 65370, RTip{}, RTip{}}}, RNode{66776, 66811, RNode{66736, 66771, RTip{}, RTip{}}, RNode{66928, 66938, RTip{}, t5_528()}}}, RNode{66995, 67001, RNode{66967, 66977, RNode{66964, 66965, RTip{}, RTip{}}, RNode{66979, 66993, RTip{}, RTip{}}}, RNode{68736, 68786, RNode{67003, 67004, RTip{}, RTip{}}, RNode{68800, 68850, RTip{}, t5_529()}}}}

def t5_531() -> RT:
  RNode{119977, 119980, RTip{}, RTip{}}

def t5_532() -> RT:
  RNode{120123, 120126, RTip{}, RTip{}}

def t5_530() -> RT:
  RNode{119982, 119993, RNode{119894, 119964, RNode{93760, 93823, RNode{71840, 71903, RTip{}, RTip{}}, RNode{119808, 119892, RTip{}, RTip{}}}, RNode{119970, 119970, RNode{119966, 119967, RTip{}, RTip{}}, RNode{119973, 119974, RTip{}, t5_531()}}}, RNode{120071, 120074, RNode{119997, 120003, RNode{119995, 119995, RTip{}, RTip{}}, RNode{120005, 120069, RTip{}, RTip{}}}, RNode{120086, 120092, RNode{120077, 120084, RTip{}, RTip{}}, RNode{120094, 120121, RTip{}, t5_532()}}}}

def t5_534() -> RT:
  RNode{120598, 120628, RTip{}, RTip{}}

def t5_535() -> RT:
  RNode{120746, 120770, RTip{}, RTip{}}

def t5_536() -> RT:
  RNode{125184, 125251, RTip{}, RTip{}}

def t5_533() -> RT:
  RNode{120630, 120654, RNode{120488, 120512, RNode{120138, 120144, RNode{120134, 120134, RTip{}, RTip{}}, RNode{120146, 120485, RTip{}, RTip{}}}, RNode{120540, 120570, RNode{120514, 120538, RTip{}, RTip{}}, RNode{120572, 120596, RTip{}, t5_534()}}}, RNode{120772, 120779, RNode{120688, 120712, RNode{120656, 120686, RTip{}, RTip{}}, RNode{120714, 120744, RTip{}, t5_535()}}, RNode{122635, 122654, RNode{122624, 122633, RTip{}, RTip{}}, RNode{122661, 122666, RTip{}, t5_536()}}}}

def t5() -> RT:
  RNode{11506, 11507, RNode{7680, 7957, RNode{931, 1013, t5_511(), t5_514()}, RNode{8182, 8188, t5_517(), t5_520()}}, RNode{68976, 68997, RNode{64256, 64262, t5_524(), t5_527()}, RNode{120128, 120132, t5_530(), t5_533()}}}

def t5ia() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def t5na() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def up_5(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t5(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t5(), False{}, t5ia(), RTip{}}
        case True{}:
          UP{t5(), True{}, t5na(), RTip{}}

# \p{Lm}: 75 ranges
def t6_537() -> RT:
  RNode{748, 748, RNode{710, 721, RNode{688, 705, RTip{}, RTip{}}, RNode{736, 740, RTip{}, RTip{}}}, RNode{884, 884, RNode{750, 750, RTip{}, RTip{}}, RNode{890, 890, RTip{}, RNode{1369, 1369, RTip{}, RTip{}}}}}

def t6_538() -> RT:
  RNode{2084, 2084, RNode{2036, 2037, RNode{1765, 1766, RTip{}, RTip{}}, RNode{2042, 2042, RTip{}, RNode{2074, 2074, RTip{}, RTip{}}}}, RNode{2249, 2249, RNode{2088, 2088, RTip{}, RTip{}}, RNode{2417, 2417, RTip{}, RNode{3654, 3654, RTip{}, RTip{}}}}}

def t6_539() -> RT:
  RNode{6823, 6823, RNode{6103, 6103, RNode{4348, 4348, RTip{}, RTip{}}, RNode{6211, 6211, RTip{}, RTip{}}}, RNode{7468, 7530, RNode{7288, 7293, RTip{}, RTip{}}, RNode{7544, 7544, RTip{}, RNode{7579, 7615, RTip{}, RTip{}}}}}

def t6_540() -> RT:
  RNode{11823, 11823, RNode{8336, 8348, RNode{8319, 8319, RTip{}, RTip{}}, RNode{11388, 11389, RTip{}, RNode{11631, 11631, RTip{}, RTip{}}}}, RNode{12337, 12341, RNode{12293, 12293, RTip{}, RTip{}}, RNode{12347, 12347, RTip{}, RNode{12445, 12446, RTip{}, RTip{}}}}}

def t6_541() -> RT:
  RNode{42623, 42623, RNode{42232, 42237, RNode{40981, 40981, RTip{}, RTip{}}, RNode{42508, 42508, RTip{}, RTip{}}}, RNode{42775, 42783, RNode{42652, 42653, RTip{}, RTip{}}, RNode{42864, 42864, RTip{}, RNode{42888, 42888, RTip{}, RTip{}}}}}

def t6_542() -> RT:
  RNode{43741, 43741, RNode{43471, 43471, RNode{43000, 43001, RTip{}, RTip{}}, RNode{43494, 43494, RTip{}, RNode{43632, 43632, RTip{}, RTip{}}}}, RNode{43868, 43871, RNode{43763, 43764, RTip{}, RTip{}}, RNode{43881, 43881, RTip{}, RNode{65392, 65392, RTip{}, RTip{}}}}}

def t6_543() -> RT:
  RNode{68942, 68942, RNode{67463, 67504, RNode{67456, 67461, RTip{}, RTip{}}, RNode{67506, 67514, RTip{}, RTip{}}}, RNode{92992, 92995, RNode{68975, 68975, RTip{}, RTip{}}, RNode{93504, 93506, RTip{}, RNode{93547, 93548, RTip{}, RTip{}}}}}

def t6_544() -> RT:
  RNode{110589, 110590, RNode{94179, 94179, RNode{94176, 94177, RTip{}, RTip{}}, RNode{110576, 110579, RTip{}, RNode{110581, 110587, RTip{}, RTip{}}}}, RNode{123191, 123197, RNode{122928, 122989, RTip{}, RTip{}}, RNode{124139, 124139, RTip{}, RNode{125259, 125259, RTip{}, RTip{}}}}}

def t6() -> RT:
  RNode{12540, 12542, RNode{3782, 3782, RNode{1600, 1600, t6_537(), t6_538()}, RNode{8305, 8305, t6_539(), t6_540()}}, RNode{65438, 65439, RNode{42994, 42996, t6_541(), t6_542()}, RNode{94099, 94111, t6_543(), t6_544()}}}

def up_6(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t6(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t6(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t6(), True{}, RTip{}, RTip{}}

# \p{Lo}: 528 ranges
def t7_546() -> RT:
  RNode{186, 186, RNode{170, 170, RTip{}, RTip{}}, RNode{443, 443, RTip{}, RTip{}}}

def t7_547() -> RT:
  RNode{1488, 1514, RNode{660, 660, RTip{}, RTip{}}, RNode{1519, 1522, RTip{}, RTip{}}}

def t7_548() -> RT:
  RNode{1646, 1647, RNode{1601, 1610, RTip{}, RTip{}}, RNode{1649, 1747, RTip{}, RTip{}}}

def t7_549() -> RT:
  RNode{1786, 1788, RNode{1774, 1775, RTip{}, RTip{}}, RNode{1791, 1791, RTip{}, RTip{}}}

def t7_550() -> RT:
  RNode{1869, 1957, RNode{1810, 1839, RTip{}, RTip{}}, RNode{1969, 1969, RTip{}, RTip{}}}

def t7_551() -> RT:
  RNode{2112, 2136, RNode{2048, 2069, RTip{}, RTip{}}, RNode{2144, 2154, RTip{}, RTip{}}}

def t7_552() -> RT:
  RNode{2208, 2248, RNode{2185, 2190, RTip{}, RTip{}}, RNode{2308, 2361, RTip{}, RTip{}}}

def t7_553() -> RT:
  RNode{2392, 2401, RNode{2384, 2384, RTip{}, RTip{}}, RNode{2418, 2432, RTip{}, RNode{2437, 2444, RTip{}, RTip{}}}}

def t7_554() -> RT:
  RNode{2474, 2480, RNode{2451, 2472, RTip{}, RTip{}}, RNode{2482, 2482, RTip{}, RTip{}}}

def t7_555() -> RT:
  RNode{2510, 2510, RNode{2493, 2493, RTip{}, RTip{}}, RNode{2524, 2525, RTip{}, RTip{}}}

def t7_556() -> RT:
  RNode{2556, 2556, RNode{2544, 2545, RTip{}, RTip{}}, RNode{2565, 2570, RTip{}, RTip{}}}

def t7_557() -> RT:
  RNode{2602, 2608, RNode{2579, 2600, RTip{}, RTip{}}, RNode{2610, 2611, RTip{}, RTip{}}}

def t7_558() -> RT:
  RNode{2649, 2652, RNode{2616, 2617, RTip{}, RTip{}}, RNode{2654, 2654, RTip{}, RTip{}}}

def t7_559() -> RT:
  RNode{2703, 2705, RNode{2693, 2701, RTip{}, RTip{}}, RNode{2707, 2728, RTip{}, RTip{}}}

def t7_560() -> RT:
  RNode{2741, 2745, RNode{2738, 2739, RTip{}, RTip{}}, RNode{2749, 2749, RTip{}, RTip{}}}

def t7_561() -> RT:
  RNode{2809, 2809, RNode{2784, 2785, RTip{}, RTip{}}, RNode{2821, 2828, RTip{}, RNode{2831, 2832, RTip{}, RTip{}}}}

def t7_545() -> RT:
  RNode{2447, 2448, RNode{1808, 1808, RNode{1568, 1599, RNode{448, 451, t7_546(), t7_547()}, RNode{1749, 1749, t7_548(), t7_549()}}, RNode{2160, 2183, RNode{1994, 2026, t7_550(), t7_551()}, RNode{2365, 2365, t7_552(), t7_553()}}}, RNode{2613, 2614, RNode{2527, 2529, RNode{2486, 2489, t7_554(), t7_555()}, RNode{2575, 2576, t7_556(), t7_557()}}, RNode{2730, 2736, RNode{2674, 2676, t7_558(), t7_559()}, RNode{2768, 2768, t7_560(), t7_561()}}}}

def t7_563() -> RT:
  RNode{2866, 2867, RNode{2858, 2864, RTip{}, RTip{}}, RNode{2869, 2873, RTip{}, RTip{}}}

def t7_564() -> RT:
  RNode{2911, 2913, RNode{2908, 2909, RTip{}, RTip{}}, RNode{2929, 2929, RTip{}, RTip{}}}

def t7_565() -> RT:
  RNode{2958, 2960, RNode{2949, 2954, RTip{}, RTip{}}, RNode{2962, 2965, RTip{}, RTip{}}}

def t7_566() -> RT:
  RNode{2974, 2975, RNode{2972, 2972, RTip{}, RTip{}}, RNode{2979, 2980, RTip{}, RTip{}}}

def t7_567() -> RT:
  RNode{3024, 3024, RNode{2990, 3001, RTip{}, RTip{}}, RNode{3077, 3084, RTip{}, RTip{}}}

def t7_568() -> RT:
  RNode{3114, 3129, RNode{3090, 3112, RTip{}, RTip{}}, RNode{3133, 3133, RTip{}, RTip{}}}

def t7_569() -> RT:
  RNode{3168, 3169, RNode{3165, 3165, RTip{}, RTip{}}, RNode{3200, 3200, RTip{}, RTip{}}}

def t7_570() -> RT:
  RNode{3218, 3240, RNode{3214, 3216, RTip{}, RTip{}}, RNode{3242, 3251, RTip{}, RNode{3253, 3257, RTip{}, RTip{}}}}

def t7_571() -> RT:
  RNode{3296, 3297, RNode{3293, 3294, RTip{}, RTip{}}, RNode{3313, 3314, RTip{}, RTip{}}}

def t7_572() -> RT:
  RNode{3346, 3386, RNode{3342, 3344, RTip{}, RTip{}}, RNode{3389, 3389, RTip{}, RTip{}}}

def t7_573() -> RT:
  RNode{3423, 3425, RNode{3412, 3414, RTip{}, RTip{}}, RNode{3450, 3455, RTip{}, RTip{}}}

def t7_574() -> RT:
  RNode{3507, 3515, RNode{3482, 3505, RTip{}, RTip{}}, RNode{3517, 3517, RTip{}, RTip{}}}

def t7_575() -> RT:
  RNode{3634, 3635, RNode{3585, 3632, RTip{}, RTip{}}, RNode{3648, 3653, RTip{}, RTip{}}}

def t7_576() -> RT:
  RNode{3718, 3722, RNode{3716, 3716, RTip{}, RTip{}}, RNode{3724, 3747, RTip{}, RTip{}}}

def t7_577() -> RT:
  RNode{3762, 3763, RNode{3751, 3760, RTip{}, RTip{}}, RNode{3773, 3773, RTip{}, RTip{}}}

def t7_578() -> RT:
  RNode{3840, 3840, RNode{3804, 3807, RTip{}, RTip{}}, RNode{3904, 3911, RTip{}, RNode{3913, 3948, RTip{}, RTip{}}}}

def t7_562() -> RT:
  RNode{3261, 3261, RNode{2984, 2986, RNode{2947, 2947, RNode{2877, 2877, t7_563(), t7_564()}, RNode{2969, 2970, t7_565(), t7_566()}}, RNode{3160, 3162, RNode{3086, 3088, t7_567(), t7_568()}, RNode{3205, 3212, t7_569(), t7_570()}}}, RNode{3520, 3526, RNode{3406, 3406, RNode{3332, 3340, t7_571(), t7_572()}, RNode{3461, 3478, t7_573(), t7_574()}}, RNode{3749, 3749, RNode{3713, 3714, t7_575(), t7_576()}, RNode{3776, 3780, t7_577(), t7_578()}}}}

def t7_580() -> RT:
  RNode{4159, 4159, RNode{4096, 4138, RTip{}, RTip{}}, RNode{4176, 4181, RTip{}, RTip{}}}

def t7_581() -> RT:
  RNode{4197, 4198, RNode{4193, 4193, RTip{}, RTip{}}, RNode{4206, 4208, RTip{}, RTip{}}}

def t7_582() -> RT:
  RNode{4352, 4680, RNode{4238, 4238, RTip{}, RTip{}}, RNode{4682, 4685, RTip{}, RTip{}}}

def t7_583() -> RT:
  RNode{4698, 4701, RNode{4696, 4696, RTip{}, RTip{}}, RNode{4704, 4744, RTip{}, RTip{}}}

def t7_584() -> RT:
  RNode{4786, 4789, RNode{4752, 4784, RTip{}, RTip{}}, RNode{4792, 4798, RTip{}, RTip{}}}

def t7_585() -> RT:
  RNode{4808, 4822, RNode{4802, 4805, RTip{}, RTip{}}, RNode{4824, 4880, RTip{}, RTip{}}}

def t7_586() -> RT:
  RNode{4992, 5007, RNode{4888, 4954, RTip{}, RTip{}}, RNode{5121, 5740, RTip{}, RTip{}}}

def t7_587() -> RT:
  RNode{5792, 5866, RNode{5761, 5786, RTip{}, RTip{}}, RNode{5873, 5880, RTip{}, RNode{5888, 5905, RTip{}, RTip{}}}}

def t7_588() -> RT:
  RNode{5984, 5996, RNode{5952, 5969, RTip{}, RTip{}}, RNode{5998, 6000, RTip{}, RTip{}}}

def t7_589() -> RT:
  RNode{6176, 6210, RNode{6108, 6108, RTip{}, RTip{}}, RNode{6212, 6264, RTip{}, RTip{}}}

def t7_590() -> RT:
  RNode{6314, 6314, RNode{6279, 6312, RTip{}, RTip{}}, RNode{6320, 6389, RTip{}, RTip{}}}

def t7_591() -> RT:
  RNode{6512, 6516, RNode{6480, 6509, RTip{}, RTip{}}, RNode{6528, 6571, RTip{}, RTip{}}}

def t7_592() -> RT:
  RNode{6688, 6740, RNode{6656, 6678, RTip{}, RTip{}}, RNode{6917, 6963, RTip{}, RTip{}}}

def t7_593() -> RT:
  RNode{7086, 7087, RNode{7043, 7072, RTip{}, RTip{}}, RNode{7098, 7141, RTip{}, RTip{}}}

def t7_594() -> RT:
  RNode{7258, 7287, RNode{7245, 7247, RTip{}, RTip{}}, RNode{7401, 7404, RTip{}, RTip{}}}

def t7_595() -> RT:
  RNode{7418, 7418, RNode{7413, 7414, RTip{}, RTip{}}, RNode{8501, 8504, RTip{}, RNode{11568, 11623, RTip{}, RTip{}}}}

def t7_579() -> RT:
  RNode{5919, 5937, RNode{4746, 4749, RNode{4213, 4225, RNode{4186, 4189, t7_580(), t7_581()}, RNode{4688, 4694, t7_582(), t7_583()}}, RNode{4882, 4885, RNode{4800, 4800, t7_584(), t7_585()}, RNode{5743, 5759, t7_586(), t7_587()}}}, RNode{6576, 6601, RNode{6272, 6276, RNode{6016, 6067, t7_588(), t7_589()}, RNode{6400, 6430, t7_590(), t7_591()}}, RNode{7168, 7203, RNode{6981, 6988, t7_592(), t7_593()}, RNode{7406, 7411, t7_594(), t7_595()}}}}

def t7_597() -> RT:
  RNode{11688, 11694, RNode{11680, 11686, RTip{}, RTip{}}, RNode{11696, 11702, RTip{}, RTip{}}}

def t7_598() -> RT:
  RNode{11720, 11726, RNode{11712, 11718, RTip{}, RTip{}}, RNode{11728, 11734, RTip{}, RTip{}}}

def t7_599() -> RT:
  RNode{12348, 12348, RNode{12294, 12294, RTip{}, RTip{}}, RNode{12353, 12438, RTip{}, RTip{}}}

def t7_600() -> RT:
  RNode{12543, 12543, RNode{12449, 12538, RTip{}, RTip{}}, RNode{12549, 12591, RTip{}, RTip{}}}

def t7_601() -> RT:
  RNode{12784, 12799, RNode{12704, 12735, RTip{}, RTip{}}, RNode{13312, 19903, RTip{}, RTip{}}}

def t7_602() -> RT:
  RNode{42192, 42231, RNode{40982, 42124, RTip{}, RTip{}}, RNode{42240, 42507, RTip{}, RTip{}}}

def t7_603() -> RT:
  RNode{42606, 42606, RNode{42538, 42539, RTip{}, RTip{}}, RNode{42656, 42725, RTip{}, RTip{}}}

def t7_604() -> RT:
  RNode{43003, 43009, RNode{42999, 42999, RTip{}, RTip{}}, RNode{43011, 43013, RTip{}, RNode{43015, 43018, RTip{}, RTip{}}}}

def t7_605() -> RT:
  RNode{43138, 43187, RNode{43072, 43123, RTip{}, RTip{}}, RNode{43250, 43255, RTip{}, RTip{}}}

def t7_606() -> RT:
  RNode{43274, 43301, RNode{43261, 43262, RTip{}, RTip{}}, RNode{43312, 43334, RTip{}, RTip{}}}

def t7_607() -> RT:
  RNode{43488, 43492, RNode{43396, 43442, RTip{}, RTip{}}, RNode{43495, 43503, RTip{}, RTip{}}}

def t7_608() -> RT:
  RNode{43584, 43586, RNode{43520, 43560, RTip{}, RTip{}}, RNode{43588, 43595, RTip{}, RTip{}}}

def t7_609() -> RT:
  RNode{43642, 43642, RNode{43633, 43638, RTip{}, RTip{}}, RNode{43646, 43695, RTip{}, RTip{}}}

def t7_610() -> RT:
  RNode{43705, 43709, RNode{43701, 43702, RTip{}, RTip{}}, RNode{43712, 43712, RTip{}, RTip{}}}

def t7_611() -> RT:
  RNode{43744, 43754, RNode{43739, 43740, RTip{}, RTip{}}, RNode{43762, 43762, RTip{}, RTip{}}}

def t7_612() -> RT:
  RNode{43793, 43798, RNode{43785, 43790, RTip{}, RTip{}}, RNode{43808, 43814, RTip{}, RNode{43816, 43822, RTip{}, RTip{}}}}

def t7_596() -> RT:
  RNode{43020, 43042, RNode{12593, 12686, RNode{11736, 11742, RNode{11704, 11710, t7_597(), t7_598()}, RNode{12447, 12447, t7_599(), t7_600()}}, RNode{42512, 42527, RNode{19968, 40980, t7_601(), t7_602()}, RNode{42895, 42895, t7_603(), t7_604()}}}, RNode{43616, 43631, RNode{43360, 43388, RNode{43259, 43259, t7_605(), t7_606()}, RNode{43514, 43518, t7_607(), t7_608()}}, RNode{43714, 43714, RNode{43697, 43697, t7_609(), t7_610()}, RNode{43777, 43782, t7_611(), t7_612()}}}}

def t7_614() -> RT:
  RNode{55216, 55238, RNode{44032, 55203, RTip{}, RTip{}}, RNode{55243, 55291, RTip{}, RTip{}}}

def t7_615() -> RT:
  RNode{64285, 64285, RNode{64112, 64217, RTip{}, RTip{}}, RNode{64287, 64296, RTip{}, RTip{}}}

def t7_616() -> RT:
  RNode{64318, 64318, RNode{64312, 64316, RTip{}, RTip{}}, RNode{64320, 64321, RTip{}, RTip{}}}

def t7_617() -> RT:
  RNode{64467, 64829, RNode{64326, 64433, RTip{}, RTip{}}, RNode{64848, 64911, RTip{}, RTip{}}}

def t7_618() -> RT:
  RNode{65136, 65140, RNode{65008, 65019, RTip{}, RTip{}}, RNode{65142, 65276, RTip{}, RTip{}}}

def t7_619() -> RT:
  RNode{65440, 65470, RNode{65393, 65437, RTip{}, RTip{}}, RNode{65474, 65479, RTip{}, RTip{}}}

def t7_620() -> RT:
  RNode{65498, 65500, RNode{65490, 65495, RTip{}, RTip{}}, RNode{65536, 65547, RTip{}, RTip{}}}

def t7_621() -> RT:
  RNode{65596, 65597, RNode{65576, 65594, RTip{}, RTip{}}, RNode{65599, 65613, RTip{}, RNode{65616, 65629, RTip{}, RTip{}}}}

def t7_622() -> RT:
  RNode{66208, 66256, RNode{66176, 66204, RTip{}, RTip{}}, RNode{66304, 66335, RTip{}, RTip{}}}

def t7_623() -> RT:
  RNode{66384, 66421, RNode{66370, 66377, RTip{}, RTip{}}, RNode{66432, 66461, RTip{}, RTip{}}}

def t7_624() -> RT:
  RNode{66640, 66717, RNode{66504, 66511, RTip{}, RTip{}}, RNode{66816, 66855, RTip{}, RTip{}}}

def t7_625() -> RT:
  RNode{67072, 67382, RNode{67008, 67059, RTip{}, RTip{}}, RNode{67392, 67413, RTip{}, RTip{}}}

def t7_626() -> RT:
  RNode{67592, 67592, RNode{67584, 67589, RTip{}, RTip{}}, RNode{67594, 67637, RTip{}, RTip{}}}

def t7_627() -> RT:
  RNode{67647, 67669, RNode{67644, 67644, RTip{}, RTip{}}, RNode{67680, 67702, RTip{}, RTip{}}}

def t7_628() -> RT:
  RNode{67828, 67829, RNode{67808, 67826, RTip{}, RTip{}}, RNode{67840, 67861, RTip{}, RTip{}}}

def t7_629() -> RT:
  RNode{68030, 68031, RNode{67968, 68023, RTip{}, RTip{}}, RNode{68096, 68096, RTip{}, RNode{68112, 68115, RTip{}, RTip{}}}}

def t7_613() -> RT:
  RNode{65664, 65786, RNode{64914, 64967, RNode{64298, 64310, RNode{63744, 64109, t7_614(), t7_615()}, RNode{64323, 64324, t7_616(), t7_617()}}, RNode{65482, 65487, RNode{65382, 65391, t7_618(), t7_619()}, RNode{65549, 65574, t7_620(), t7_621()}}}, RNode{67424, 67431, RNode{66464, 66499, RNode{66349, 66368, t7_622(), t7_623()}, RNode{66864, 66915, t7_624(), t7_625()}}, RNode{67712, 67742, RNode{67639, 67640, t7_626(), t7_627()}, RNode{67872, 67897, t7_628(), t7_629()}}}}

def t7_631() -> RT:
  RNode{68192, 68220, RNode{68121, 68149, RTip{}, RTip{}}, RNode{68224, 68252, RTip{}, RTip{}}}

def t7_632() -> RT:
  RNode{68352, 68405, RNode{68297, 68324, RTip{}, RTip{}}, RNode{68416, 68437, RTip{}, RTip{}}}

def t7_633() -> RT:
  RNode{68608, 68680, RNode{68480, 68497, RTip{}, RTip{}}, RNode{68864, 68899, RTip{}, RTip{}}}

def t7_634() -> RT:
  RNode{69248, 69289, RNode{68943, 68943, RTip{}, RTip{}}, RNode{69296, 69297, RTip{}, RTip{}}}

def t7_635() -> RT:
  RNode{69415, 69415, RNode{69376, 69404, RTip{}, RTip{}}, RNode{69424, 69445, RTip{}, RTip{}}}

def t7_636() -> RT:
  RNode{69600, 69622, RNode{69552, 69572, RTip{}, RTip{}}, RNode{69635, 69687, RTip{}, RTip{}}}

def t7_637() -> RT:
  RNode{69763, 69807, RNode{69749, 69749, RTip{}, RTip{}}, RNode{69840, 69864, RTip{}, RTip{}}}

def t7_638() -> RT:
  RNode{69959, 69959, RNode{69956, 69956, RTip{}, RTip{}}, RNode{69968, 70002, RTip{}, RNode{70006, 70006, RTip{}, RTip{}}}}

def t7_639() -> RT:
  RNode{70106, 70106, RNode{70081, 70084, RTip{}, RTip{}}, RNode{70108, 70108, RTip{}, RTip{}}}

def t7_640() -> RT:
  RNode{70207, 70208, RNode{70163, 70187, RTip{}, RTip{}}, RNode{70272, 70278, RTip{}, RTip{}}}

def t7_641() -> RT:
  RNode{70287, 70301, RNode{70282, 70285, RTip{}, RTip{}}, RNode{70303, 70312, RTip{}, RTip{}}}

def t7_642() -> RT:
  RNode{70415, 70416, RNode{70405, 70412, RTip{}, RTip{}}, RNode{70419, 70440, RTip{}, RTip{}}}

def t7_643() -> RT:
  RNode{70453, 70457, RNode{70450, 70451, RTip{}, RTip{}}, RNode{70461, 70461, RTip{}, RTip{}}}

def t7_644() -> RT:
  RNode{70528, 70537, RNode{70493, 70497, RTip{}, RTip{}}, RNode{70539, 70539, RTip{}, RTip{}}}

def t7_645() -> RT:
  RNode{70583, 70583, RNode{70544, 70581, RTip{}, RTip{}}, RNode{70609, 70609, RTip{}, RTip{}}}

def t7_646() -> RT:
  RNode{70727, 70730, RNode{70656, 70708, RTip{}, RTip{}}, RNode{70751, 70753, RTip{}, RNode{70784, 70831, RTip{}, RTip{}}}}

def t7_630() -> RT:
  RNode{70019, 70066, RNode{69314, 69316, RNode{68448, 68466, RNode{68288, 68295, t7_631(), t7_632()}, RNode{68938, 68941, t7_633(), t7_634()}}, RNode{69745, 69746, RNode{69488, 69505, t7_635(), t7_636()}, RNode{69891, 69926, t7_637(), t7_638()}}}, RNode{70442, 70448, RNode{70280, 70280, RNode{70144, 70161, t7_639(), t7_640()}, RNode{70320, 70366, t7_641(), t7_642()}}, RNode{70542, 70542, RNode{70480, 70480, t7_643(), t7_644()}, RNode{70611, 70611, t7_645(), t7_646()}}}}

def t7_648() -> RT:
  RNode{71040, 71086, RNode{70855, 70855, RTip{}, RTip{}}, RNode{71128, 71131, RTip{}, RTip{}}}

def t7_649() -> RT:
  RNode{71296, 71338, RNode{71236, 71236, RTip{}, RTip{}}, RNode{71352, 71352, RTip{}, RTip{}}}

def t7_650() -> RT:
  RNode{71680, 71723, RNode{71488, 71494, RTip{}, RTip{}}, RNode{71935, 71942, RTip{}, RTip{}}}

def t7_651() -> RT:
  RNode{71957, 71958, RNode{71948, 71955, RTip{}, RTip{}}, RNode{71960, 71983, RTip{}, RTip{}}}

def t7_652() -> RT:
  RNode{72096, 72103, RNode{72001, 72001, RTip{}, RTip{}}, RNode{72106, 72144, RTip{}, RTip{}}}

def t7_653() -> RT:
  RNode{72192, 72192, RNode{72163, 72163, RTip{}, RTip{}}, RNode{72203, 72242, RTip{}, RTip{}}}

def t7_654() -> RT:
  RNode{72284, 72329, RNode{72272, 72272, RTip{}, RTip{}}, RNode{72349, 72349, RTip{}, RTip{}}}

def t7_655() -> RT:
  RNode{72704, 72712, RNode{72640, 72672, RTip{}, RTip{}}, RNode{72714, 72750, RTip{}, RNode{72768, 72768, RTip{}, RTip{}}}}

def t7_656() -> RT:
  RNode{72968, 72969, RNode{72960, 72966, RTip{}, RTip{}}, RNode{72971, 73008, RTip{}, RTip{}}}

def t7_657() -> RT:
  RNode{73063, 73064, RNode{73056, 73061, RTip{}, RTip{}}, RNode{73066, 73097, RTip{}, RTip{}}}

def t7_658() -> RT:
  RNode{73474, 73474, RNode{73440, 73458, RTip{}, RTip{}}, RNode{73476, 73488, RTip{}, RTip{}}}

def t7_659() -> RT:
  RNode{73728, 74649, RNode{73648, 73648, RTip{}, RTip{}}, RNode{74880, 75075, RTip{}, RTip{}}}

def t7_660() -> RT:
  RNode{78913, 78918, RNode{77824, 78895, RTip{}, RTip{}}, RNode{78944, 82938, RTip{}, RTip{}}}

def t7_661() -> RT:
  RNode{92160, 92728, RNode{90368, 90397, RTip{}, RTip{}}, RNode{92736, 92766, RTip{}, RTip{}}}

def t7_662() -> RT:
  RNode{92928, 92975, RNode{92880, 92909, RTip{}, RTip{}}, RNode{93027, 93047, RTip{}, RTip{}}}

def t7_663() -> RT:
  RNode{93952, 94026, RNode{93507, 93546, RTip{}, RTip{}}, RNode{94032, 94032, RTip{}, RNode{94208, 100343, RTip{}, RTip{}}}}

def t7_647() -> RT:
  RNode{72818, 72847, RNode{71999, 71999, RNode{71424, 71450, RNode{71168, 71215, t7_648(), t7_649()}, RNode{71945, 71945, t7_650(), t7_651()}}, RNode{72250, 72250, RNode{72161, 72161, t7_652(), t7_653()}, RNode{72368, 72440, t7_654(), t7_655()}}}, RNode{77712, 77808, RNode{73112, 73112, RNode{73030, 73030, t7_656(), t7_657()}, RNode{73490, 73523, t7_658(), t7_659()}}, RNode{92784, 92862, RNode{82944, 83526, t7_660(), t7_661()}, RNode{93053, 93071, t7_662(), t7_663()}}}}

def t7_665() -> RT:
  RNode{110592, 110882, RNode{101631, 101640, RTip{}, RTip{}}, RNode{110898, 110898, RTip{}, RTip{}}}

def t7_666() -> RT:
  RNode{110948, 110951, RNode{110933, 110933, RTip{}, RTip{}}, RNode{110960, 111355, RTip{}, RTip{}}}

def t7_667() -> RT:
  RNode{113792, 113800, RNode{113776, 113788, RTip{}, RTip{}}, RNode{113808, 113817, RTip{}, RTip{}}}

def t7_668() -> RT:
  RNode{123214, 123214, RNode{123136, 123180, RTip{}, RTip{}}, RNode{123536, 123565, RTip{}, RTip{}}}

def t7_669() -> RT:
  RNode{124368, 124397, RNode{124112, 124138, RTip{}, RTip{}}, RNode{124400, 124400, RTip{}, RTip{}}}

def t7_670() -> RT:
  RNode{124909, 124910, RNode{124904, 124907, RTip{}, RTip{}}, RNode{124912, 124926, RTip{}, RTip{}}}

def t7_671() -> RT:
  RNode{126469, 126495, RNode{126464, 126467, RTip{}, RTip{}}, RNode{126497, 126498, RTip{}, RTip{}}}

def t7_672() -> RT:
  RNode{126505, 126514, RNode{126503, 126503, RTip{}, RTip{}}, RNode{126516, 126519, RTip{}, RNode{126521, 126521, RTip{}, RTip{}}}}

def t7_673() -> RT:
  RNode{126535, 126535, RNode{126530, 126530, RTip{}, RTip{}}, RNode{126537, 126537, RTip{}, RTip{}}}

def t7_674() -> RT:
  RNode{126545, 126546, RNode{126541, 126543, RTip{}, RTip{}}, RNode{126548, 126548, RTip{}, RTip{}}}

def t7_675() -> RT:
  RNode{126555, 126555, RNode{126553, 126553, RTip{}, RTip{}}, RNode{126557, 126557, RTip{}, RTip{}}}

def t7_676() -> RT:
  RNode{126564, 126564, RNode{126561, 126562, RTip{}, RTip{}}, RNode{126567, 126570, RTip{}, RNode{126572, 126578, RTip{}, RTip{}}}}

def t7_677() -> RT:
  RNode{126590, 126590, RNode{126585, 126588, RTip{}, RTip{}}, RNode{126592, 126601, RTip{}, RTip{}}}

def t7_678() -> RT:
  RNode{126629, 126633, RNode{126625, 126627, RTip{}, RTip{}}, RNode{126635, 126651, RTip{}, RTip{}}}

def t7_679() -> RT:
  RNode{177984, 178205, RNode{173824, 177977, RTip{}, RTip{}}, RNode{178208, 183969, RTip{}, RTip{}}}

def t7_680() -> RT:
  RNode{194560, 195101, RNode{191472, 192093, RTip{}, RTip{}}, RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}}

def t7_664() -> RT:
  RNode{126523, 126523, RNode{123584, 123627, RNode{113664, 113770, RNode{110928, 110930, t7_665(), t7_666()}, RNode{122634, 122634, t7_667(), t7_668()}}, RNode{124928, 125124, RNode{124896, 124902, t7_669(), t7_670()}, RNode{126500, 126500, t7_671(), t7_672()}}}, RNode{126580, 126583, RNode{126551, 126551, RNode{126539, 126539, t7_673(), t7_674()}, RNode{126559, 126559, t7_675(), t7_676()}}, RNode{131072, 173791, RNode{126603, 126619, t7_677(), t7_678()}, RNode{183984, 191456, t7_679(), t7_680()}}}}

def t7() -> RT:
  RNode{43968, 44002, RNode{3976, 3980, RNode{2835, 2856, t7_545(), t7_562()}, RNode{11648, 11670, t7_579(), t7_596()}}, RNode{70852, 70853, RNode{68117, 68119, t7_613(), t7_630()}, RNode{100352, 101589, t7_647(), t7_664()}}}

def up_7(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t7(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t7(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t7(), True{}, RTip{}, RTip{}}

# \p{M}: 321 ranges
def t8_682() -> RT:
  RNode{768, 879, RTip{}, RTip{}}

def t8_683() -> RT:
  RNode{1425, 1469, RTip{}, RNode{1471, 1471, RTip{}, RTip{}}}

def t8_684() -> RT:
  RNode{1476, 1477, RTip{}, RTip{}}

def t8_685() -> RT:
  RNode{1552, 1562, RTip{}, RNode{1611, 1631, RTip{}, RTip{}}}

def t8_686() -> RT:
  RNode{1750, 1756, RTip{}, RTip{}}

def t8_687() -> RT:
  RNode{1767, 1768, RTip{}, RNode{1770, 1773, RTip{}, RTip{}}}

def t8_688() -> RT:
  RNode{1840, 1866, RTip{}, RTip{}}

def t8_689() -> RT:
  RNode{2027, 2035, RTip{}, RNode{2045, 2045, RTip{}, RTip{}}}

def t8_690() -> RT:
  RNode{2075, 2083, RTip{}, RTip{}}

def t8_691() -> RT:
  RNode{2089, 2093, RTip{}, RNode{2137, 2139, RTip{}, RTip{}}}

def t8_692() -> RT:
  RNode{2250, 2273, RTip{}, RTip{}}

def t8_693() -> RT:
  RNode{2362, 2364, RTip{}, RNode{2366, 2383, RTip{}, RTip{}}}

def t8_694() -> RT:
  RNode{2402, 2403, RTip{}, RTip{}}

def t8_695() -> RT:
  RNode{2492, 2492, RTip{}, RNode{2494, 2500, RTip{}, RTip{}}}

def t8_696() -> RT:
  RNode{2507, 2509, RTip{}, RTip{}}

def t8_697() -> RT:
  RNode{2530, 2531, RTip{}, RNode{2558, 2558, RTip{}, RTip{}}}

def t8_681() -> RT:
  RNode{2070, 2073, RNode{1648, 1648, RNode{1473, 1474, RNode{1155, 1161, t8_682(), t8_683()}, RNode{1479, 1479, t8_684(), t8_685()}}, RNode{1809, 1809, RNode{1759, 1764, t8_686(), t8_687()}, RNode{1958, 1968, t8_688(), t8_689()}}}, RNode{2385, 2391, RNode{2199, 2207, RNode{2085, 2087, t8_690(), t8_691()}, RNode{2275, 2307, t8_692(), t8_693()}}, RNode{2503, 2504, RNode{2433, 2435, t8_694(), t8_695()}, RNode{2519, 2519, t8_696(), t8_697()}}}}

def t8_699() -> RT:
  RNode{2620, 2620, RTip{}, RTip{}}

def t8_700() -> RT:
  RNode{2631, 2632, RTip{}, RNode{2635, 2637, RTip{}, RTip{}}}

def t8_701() -> RT:
  RNode{2672, 2673, RTip{}, RTip{}}

def t8_702() -> RT:
  RNode{2689, 2691, RTip{}, RNode{2748, 2748, RTip{}, RTip{}}}

def t8_703() -> RT:
  RNode{2759, 2761, RTip{}, RTip{}}

def t8_704() -> RT:
  RNode{2786, 2787, RTip{}, RNode{2810, 2815, RTip{}, RTip{}}}

def t8_705() -> RT:
  RNode{2876, 2876, RTip{}, RTip{}}

def t8_706() -> RT:
  RNode{2887, 2888, RTip{}, RNode{2891, 2893, RTip{}, RTip{}}}

def t8_707() -> RT:
  RNode{2914, 2915, RTip{}, RTip{}}

def t8_708() -> RT:
  RNode{3006, 3010, RTip{}, RNode{3014, 3016, RTip{}, RTip{}}}

def t8_709() -> RT:
  RNode{3031, 3031, RTip{}, RTip{}}

def t8_710() -> RT:
  RNode{3132, 3132, RTip{}, RNode{3134, 3140, RTip{}, RTip{}}}

def t8_711() -> RT:
  RNode{3146, 3149, RTip{}, RTip{}}

def t8_712() -> RT:
  RNode{3170, 3171, RTip{}, RNode{3201, 3203, RTip{}, RTip{}}}

def t8_713() -> RT:
  RNode{3262, 3268, RTip{}, RTip{}}

def t8_714() -> RT:
  RNode{3274, 3277, RTip{}, RNode{3285, 3286, RTip{}, RTip{}}}

def t8_698() -> RT:
  RNode{2901, 2903, RNode{2750, 2757, RNode{2641, 2641, RNode{2622, 2626, t8_699(), t8_700()}, RNode{2677, 2677, t8_701(), t8_702()}}, RNode{2817, 2819, RNode{2763, 2765, t8_703(), t8_704()}, RNode{2878, 2884, t8_705(), t8_706()}}}, RNode{3142, 3144, RNode{3018, 3021, RNode{2946, 2946, t8_707(), t8_708()}, RNode{3072, 3076, t8_709(), t8_710()}}, RNode{3260, 3260, RNode{3157, 3158, t8_711(), t8_712()}, RNode{3270, 3272, t8_713(), t8_714()}}}}

def t8_716() -> RT:
  RNode{3315, 3315, RTip{}, RTip{}}

def t8_717() -> RT:
  RNode{3387, 3388, RTip{}, RNode{3390, 3396, RTip{}, RTip{}}}

def t8_718() -> RT:
  RNode{3402, 3405, RTip{}, RTip{}}

def t8_719() -> RT:
  RNode{3426, 3427, RTip{}, RNode{3457, 3459, RTip{}, RTip{}}}

def t8_720() -> RT:
  RNode{3535, 3540, RTip{}, RTip{}}

def t8_721() -> RT:
  RNode{3544, 3551, RTip{}, RNode{3570, 3571, RTip{}, RTip{}}}

def t8_722() -> RT:
  RNode{3636, 3642, RTip{}, RTip{}}

def t8_723() -> RT:
  RNode{3761, 3761, RTip{}, RNode{3764, 3772, RTip{}, RTip{}}}

def t8_724() -> RT:
  RNode{3864, 3865, RTip{}, RTip{}}

def t8_725() -> RT:
  RNode{3895, 3895, RTip{}, RNode{3897, 3897, RTip{}, RTip{}}}

def t8_726() -> RT:
  RNode{3953, 3972, RTip{}, RTip{}}

def t8_727() -> RT:
  RNode{3981, 3991, RTip{}, RNode{3993, 4028, RTip{}, RTip{}}}

def t8_728() -> RT:
  RNode{4139, 4158, RTip{}, RTip{}}

def t8_729() -> RT:
  RNode{4190, 4192, RTip{}, RNode{4194, 4196, RTip{}, RTip{}}}

def t8_730() -> RT:
  RNode{4209, 4212, RTip{}, RTip{}}

def t8_731() -> RT:
  RNode{4239, 4239, RTip{}, RNode{4250, 4253, RTip{}, RTip{}}}

def t8_715() -> RT:
  RNode{3784, 3790, RNode{3530, 3530, RNode{3398, 3400, RNode{3328, 3331, t8_716(), t8_717()}, RNode{3415, 3415, t8_718(), t8_719()}}, RNode{3633, 3633, RNode{3542, 3542, t8_720(), t8_721()}, RNode{3655, 3662, t8_722(), t8_723()}}}, RNode{4038, 4038, RNode{3902, 3903, RNode{3893, 3893, t8_724(), t8_725()}, RNode{3974, 3975, t8_726(), t8_727()}}, RNode{4199, 4205, RNode{4182, 4185, t8_728(), t8_729()}, RNode{4226, 4237, t8_730(), t8_731()}}}}

def t8_733() -> RT:
  RNode{5906, 5909, RTip{}, RTip{}}

def t8_734() -> RT:
  RNode{5970, 5971, RTip{}, RNode{6002, 6003, RTip{}, RTip{}}}

def t8_735() -> RT:
  RNode{6109, 6109, RTip{}, RTip{}}

def t8_736() -> RT:
  RNode{6159, 6159, RTip{}, RNode{6277, 6278, RTip{}, RTip{}}}

def t8_737() -> RT:
  RNode{6432, 6443, RTip{}, RTip{}}

def t8_738() -> RT:
  RNode{6679, 6683, RTip{}, RNode{6741, 6750, RTip{}, RTip{}}}

def t8_739() -> RT:
  RNode{6783, 6783, RTip{}, RTip{}}

def t8_740() -> RT:
  RNode{6912, 6916, RTip{}, RNode{6964, 6980, RTip{}, RTip{}}}

def t8_741() -> RT:
  RNode{7040, 7042, RTip{}, RTip{}}

def t8_742() -> RT:
  RNode{7142, 7155, RTip{}, RNode{7204, 7223, RTip{}, RTip{}}}

def t8_743() -> RT:
  RNode{7380, 7400, RTip{}, RTip{}}

def t8_744() -> RT:
  RNode{7412, 7412, RTip{}, RNode{7415, 7417, RTip{}, RTip{}}}

def t8_745() -> RT:
  RNode{8400, 8432, RTip{}, RTip{}}

def t8_746() -> RT:
  RNode{11647, 11647, RTip{}, RNode{11744, 11775, RTip{}, RTip{}}}

def t8_747() -> RT:
  RNode{12441, 12442, RTip{}, RNode{42607, 42610, RTip{}, RTip{}}}

def t8_748() -> RT:
  RNode{42654, 42655, RTip{}, RNode{42736, 42737, RTip{}, RTip{}}}

def t8_732() -> RT:
  RNode{7019, 7027, RNode{6313, 6313, RNode{6068, 6099, RNode{5938, 5940, t8_733(), t8_734()}, RNode{6155, 6157, t8_735(), t8_736()}}, RNode{6752, 6780, RNode{6448, 6459, t8_737(), t8_738()}, RNode{6832, 6862, t8_739(), t8_740()}}}, RNode{7616, 7679, RNode{7376, 7378, RNode{7073, 7085, t8_741(), t8_742()}, RNode{7405, 7405, t8_743(), t8_744()}}, RNode{12330, 12335, RNode{11503, 11505, t8_745(), t8_746()}, RNode{42612, 42621, t8_747(), t8_748()}}}}

def t8_750() -> RT:
  RNode{43014, 43014, RTip{}, RTip{}}

def t8_751() -> RT:
  RNode{43043, 43047, RTip{}, RNode{43052, 43052, RTip{}, RTip{}}}

def t8_752() -> RT:
  RNode{43188, 43205, RTip{}, RTip{}}

def t8_753() -> RT:
  RNode{43263, 43263, RTip{}, RNode{43302, 43309, RTip{}, RTip{}}}

def t8_754() -> RT:
  RNode{43392, 43395, RTip{}, RTip{}}

def t8_755() -> RT:
  RNode{43493, 43493, RTip{}, RNode{43561, 43574, RTip{}, RTip{}}}

def t8_756() -> RT:
  RNode{43596, 43597, RTip{}, RTip{}}

def t8_757() -> RT:
  RNode{43696, 43696, RTip{}, RNode{43698, 43700, RTip{}, RTip{}}}

def t8_758() -> RT:
  RNode{43710, 43711, RTip{}, RTip{}}

def t8_759() -> RT:
  RNode{43755, 43759, RTip{}, RNode{43765, 43766, RTip{}, RTip{}}}

def t8_760() -> RT:
  RNode{44012, 44013, RTip{}, RTip{}}

def t8_761() -> RT:
  RNode{65024, 65039, RTip{}, RNode{65056, 65071, RTip{}, RTip{}}}

def t8_762() -> RT:
  RNode{66272, 66272, RTip{}, RTip{}}

def t8_763() -> RT:
  RNode{68097, 68099, RTip{}, RNode{68101, 68102, RTip{}, RTip{}}}

def t8_764() -> RT:
  RNode{68152, 68154, RTip{}, RTip{}}

def t8_765() -> RT:
  RNode{68325, 68326, RTip{}, RNode{68900, 68903, RTip{}, RTip{}}}

def t8_749() -> RT:
  RNode{43703, 43704, RNode{43335, 43347, RNode{43136, 43137, RNode{43019, 43019, t8_750(), t8_751()}, RNode{43232, 43249, t8_752(), t8_753()}}, RNode{43587, 43587, RNode{43443, 43456, t8_754(), t8_755()}, RNode{43643, 43645, t8_756(), t8_757()}}}, RNode{66045, 66045, RNode{44003, 44010, RNode{43713, 43713, t8_758(), t8_759()}, RNode{64286, 64286, t8_760(), t8_761()}}, RNode{68108, 68111, RNode{66422, 66426, t8_762(), t8_763()}, RNode{68159, 68159, t8_764(), t8_765()}}}}

def t8_767() -> RT:
  RNode{69291, 69292, RTip{}, RTip{}}

def t8_768() -> RT:
  RNode{69446, 69456, RTip{}, RNode{69506, 69509, RTip{}, RTip{}}}

def t8_769() -> RT:
  RNode{69688, 69702, RTip{}, RTip{}}

def t8_770() -> RT:
  RNode{69747, 69748, RTip{}, RNode{69759, 69762, RTip{}, RTip{}}}

def t8_771() -> RT:
  RNode{69826, 69826, RTip{}, RTip{}}

def t8_772() -> RT:
  RNode{69927, 69940, RTip{}, RNode{69957, 69958, RTip{}, RTip{}}}

def t8_773() -> RT:
  RNode{70016, 70018, RTip{}, RTip{}}

def t8_774() -> RT:
  RNode{70089, 70092, RTip{}, RNode{70094, 70095, RTip{}, RTip{}}}

def t8_775() -> RT:
  RNode{70206, 70206, RTip{}, RTip{}}

def t8_776() -> RT:
  RNode{70367, 70378, RTip{}, RNode{70400, 70403, RTip{}, RTip{}}}

def t8_777() -> RT:
  RNode{70462, 70468, RTip{}, RTip{}}

def t8_778() -> RT:
  RNode{70475, 70477, RTip{}, RNode{70487, 70487, RTip{}, RTip{}}}

def t8_779() -> RT:
  RNode{70502, 70508, RTip{}, RTip{}}

def t8_780() -> RT:
  RNode{70584, 70592, RTip{}, RNode{70594, 70594, RTip{}, RTip{}}}

def t8_781() -> RT:
  RNode{70599, 70602, RTip{}, RTip{}}

def t8_782() -> RT:
  RNode{70610, 70610, RTip{}, RNode{70625, 70626, RTip{}, RTip{}}}

def t8_766() -> RT:
  RNode{70188, 70199, RNode{69808, 69818, RNode{69632, 69634, RNode{69372, 69375, t8_767(), t8_768()}, RNode{69744, 69744, t8_769(), t8_770()}}, RNode{70003, 70003, RNode{69888, 69890, t8_771(), t8_772()}, RNode{70067, 70080, t8_773(), t8_774()}}}, RNode{70498, 70499, RNode{70459, 70460, RNode{70209, 70209, t8_775(), t8_776()}, RNode{70471, 70472, t8_777(), t8_778()}}, RNode{70597, 70597, RNode{70512, 70516, t8_779(), t8_780()}, RNode{70604, 70608, t8_781(), t8_782()}}}}

def t8_784() -> RT:
  RNode{70750, 70750, RTip{}, RTip{}}

def t8_785() -> RT:
  RNode{71087, 71093, RTip{}, RNode{71096, 71104, RTip{}, RTip{}}}

def t8_786() -> RT:
  RNode{71216, 71232, RTip{}, RTip{}}

def t8_787() -> RT:
  RNode{71453, 71467, RTip{}, RNode{71724, 71738, RTip{}, RTip{}}}

def t8_788() -> RT:
  RNode{71991, 71992, RTip{}, RTip{}}

def t8_789() -> RT:
  RNode{72000, 72000, RTip{}, RNode{72002, 72003, RTip{}, RTip{}}}

def t8_790() -> RT:
  RNode{72154, 72160, RTip{}, RTip{}}

def t8_791() -> RT:
  RNode{72193, 72202, RTip{}, RNode{72243, 72249, RTip{}, RTip{}}}

def t8_792() -> RT:
  RNode{72263, 72263, RTip{}, RTip{}}

def t8_793() -> RT:
  RNode{72330, 72345, RTip{}, RNode{72751, 72758, RTip{}, RTip{}}}

def t8_794() -> RT:
  RNode{72850, 72871, RTip{}, RTip{}}

def t8_795() -> RT:
  RNode{73009, 73014, RTip{}, RNode{73018, 73018, RTip{}, RTip{}}}

def t8_796() -> RT:
  RNode{73023, 73029, RTip{}, RTip{}}

def t8_797() -> RT:
  RNode{73098, 73102, RTip{}, RNode{73104, 73105, RTip{}, RTip{}}}

def t8_798() -> RT:
  RNode{73459, 73462, RTip{}, RTip{}}

def t8_799() -> RT:
  RNode{73475, 73475, RTip{}, RNode{73524, 73530, RTip{}, RTip{}}}

def t8_783() -> RT:
  RNode{72251, 72254, RNode{71984, 71989, RNode{71132, 71133, RNode{70832, 70851, t8_784(), t8_785()}, RNode{71339, 71351, t8_786(), t8_787()}}, RNode{72145, 72151, RNode{71995, 71998, t8_788(), t8_789()}, RNode{72164, 72164, t8_790(), t8_791()}}}, RNode{73020, 73021, RNode{72760, 72767, RNode{72273, 72283, t8_792(), t8_793()}, RNode{72873, 72886, t8_794(), t8_795()}}, RNode{73107, 73111, RNode{73031, 73031, t8_796(), t8_797()}, RNode{73472, 73473, t8_798(), t8_799()}}}}

def t8_801() -> RT:
  RNode{73562, 73562, RTip{}, RTip{}}

def t8_802() -> RT:
  RNode{78919, 78933, RTip{}, RNode{90398, 90415, RTip{}, RTip{}}}

def t8_803() -> RT:
  RNode{92976, 92982, RTip{}, RTip{}}

def t8_804() -> RT:
  RNode{94033, 94087, RTip{}, RNode{94095, 94098, RTip{}, RTip{}}}

def t8_805() -> RT:
  RNode{94192, 94193, RTip{}, RTip{}}

def t8_806() -> RT:
  RNode{118528, 118573, RTip{}, RNode{118576, 118598, RTip{}, RTip{}}}

def t8_807() -> RT:
  RNode{119149, 119154, RTip{}, RTip{}}

def t8_808() -> RT:
  RNode{119173, 119179, RTip{}, RNode{119210, 119213, RTip{}, RTip{}}}

def t8_809() -> RT:
  RNode{121344, 121398, RTip{}, RTip{}}

def t8_810() -> RT:
  RNode{121461, 121461, RTip{}, RNode{121476, 121476, RTip{}, RTip{}}}

def t8_811() -> RT:
  RNode{121505, 121519, RTip{}, RTip{}}

def t8_812() -> RT:
  RNode{122888, 122904, RTip{}, RNode{122907, 122913, RTip{}, RTip{}}}

def t8_813() -> RT:
  RNode{122918, 122922, RTip{}, RTip{}}

def t8_814() -> RT:
  RNode{123184, 123190, RTip{}, RNode{123566, 123566, RTip{}, RTip{}}}

def t8_815() -> RT:
  RNode{124140, 124143, RTip{}, RNode{124398, 124399, RTip{}, RTip{}}}

def t8_816() -> RT:
  RNode{125252, 125258, RTip{}, RNode{917760, 917999, RTip{}, RTip{}}}

def t8_800() -> RT:
  RNode{119362, 119364, RNode{94180, 94180, RNode{92912, 92916, RNode{78912, 78912, t8_801(), t8_802()}, RNode{94031, 94031, t8_803(), t8_804()}}, RNode{119141, 119145, RNode{113821, 113822, t8_805(), t8_806()}, RNode{119163, 119170, t8_807(), t8_808()}}}, RNode{122915, 122916, RNode{121499, 121503, RNode{121403, 121452, t8_809(), t8_810()}, RNode{122880, 122886, t8_811(), t8_812()}}, RNode{123628, 123631, RNode{123023, 123023, t8_813(), t8_814()}, RNode{125136, 125142, t8_815(), t8_816()}}}}

def t8() -> RT:
  RNode{43010, 43010, RNode{3298, 3299, RNode{2561, 2563, t8_681(), t8_698()}, RNode{4957, 4959, t8_715(), t8_732()}}, RNode{70709, 70726, RNode{68969, 68973, t8_749(), t8_766()}, RNode{73534, 73538, t8_783(), t8_800()}}}

def t8ia() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def t8na() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def up_8(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t8(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t8(), False{}, t8ia(), RTip{}}
        case True{}:
          UP{t8(), True{}, t8na(), RTip{}}

# \p{Mn}: 357 ranges
def t9_818() -> RT:
  RNode{768, 879, RTip{}, RTip{}}

def t9_819() -> RT:
  RNode{1425, 1469, RTip{}, RNode{1471, 1471, RTip{}, RTip{}}}

def t9_820() -> RT:
  RNode{1476, 1477, RTip{}, RNode{1479, 1479, RTip{}, RTip{}}}

def t9_821() -> RT:
  RNode{1611, 1631, RTip{}, RNode{1648, 1648, RTip{}, RTip{}}}

def t9_822() -> RT:
  RNode{1759, 1764, RTip{}, RTip{}}

def t9_823() -> RT:
  RNode{1770, 1773, RTip{}, RNode{1809, 1809, RTip{}, RTip{}}}

def t9_824() -> RT:
  RNode{1958, 1968, RTip{}, RNode{2027, 2035, RTip{}, RTip{}}}

def t9_825() -> RT:
  RNode{2070, 2073, RTip{}, RNode{2075, 2083, RTip{}, RTip{}}}

def t9_826() -> RT:
  RNode{2089, 2093, RTip{}, RTip{}}

def t9_827() -> RT:
  RNode{2199, 2207, RTip{}, RNode{2250, 2273, RTip{}, RTip{}}}

def t9_828() -> RT:
  RNode{2362, 2362, RTip{}, RNode{2364, 2364, RTip{}, RTip{}}}

def t9_829() -> RT:
  RNode{2381, 2381, RTip{}, RNode{2385, 2391, RTip{}, RTip{}}}

def t9_830() -> RT:
  RNode{2433, 2433, RTip{}, RTip{}}

def t9_831() -> RT:
  RNode{2497, 2500, RTip{}, RNode{2509, 2509, RTip{}, RTip{}}}

def t9_832() -> RT:
  RNode{2558, 2558, RTip{}, RNode{2561, 2562, RTip{}, RTip{}}}

def t9_833() -> RT:
  RNode{2625, 2626, RTip{}, RNode{2631, 2632, RTip{}, RTip{}}}

def t9_817() -> RT:
  RNode{2085, 2087, RNode{1750, 1756, RNode{1473, 1474, RNode{1155, 1159, t9_818(), t9_819()}, RNode{1552, 1562, t9_820(), t9_821()}}, RNode{1840, 1866, RNode{1767, 1768, t9_822(), t9_823()}, RNode{2045, 2045, t9_824(), t9_825()}}}, RNode{2402, 2403, RNode{2275, 2306, RNode{2137, 2139, t9_826(), t9_827()}, RNode{2369, 2376, t9_828(), t9_829()}}, RNode{2530, 2531, RNode{2492, 2492, t9_830(), t9_831()}, RNode{2620, 2620, t9_832(), t9_833()}}}}

def t9_835() -> RT:
  RNode{2641, 2641, RTip{}, RTip{}}

def t9_836() -> RT:
  RNode{2677, 2677, RTip{}, RNode{2689, 2690, RTip{}, RTip{}}}

def t9_837() -> RT:
  RNode{2753, 2757, RTip{}, RNode{2759, 2760, RTip{}, RTip{}}}

def t9_838() -> RT:
  RNode{2786, 2787, RTip{}, RNode{2810, 2815, RTip{}, RTip{}}}

def t9_839() -> RT:
  RNode{2876, 2876, RTip{}, RTip{}}

def t9_840() -> RT:
  RNode{2881, 2884, RTip{}, RNode{2893, 2893, RTip{}, RTip{}}}

def t9_841() -> RT:
  RNode{2914, 2915, RTip{}, RNode{2946, 2946, RTip{}, RTip{}}}

def t9_842() -> RT:
  RNode{3021, 3021, RTip{}, RNode{3072, 3072, RTip{}, RTip{}}}

def t9_843() -> RT:
  RNode{3132, 3132, RTip{}, RTip{}}

def t9_844() -> RT:
  RNode{3142, 3144, RTip{}, RNode{3146, 3149, RTip{}, RTip{}}}

def t9_845() -> RT:
  RNode{3170, 3171, RTip{}, RNode{3201, 3201, RTip{}, RTip{}}}

def t9_846() -> RT:
  RNode{3263, 3263, RTip{}, RNode{3270, 3270, RTip{}, RTip{}}}

def t9_847() -> RT:
  RNode{3298, 3299, RTip{}, RNode{3328, 3329, RTip{}, RTip{}}}

def t9_848() -> RT:
  RNode{3393, 3396, RTip{}, RNode{3405, 3405, RTip{}, RTip{}}}

def t9_849() -> RT:
  RNode{3457, 3457, RTip{}, RNode{3530, 3530, RTip{}, RTip{}}}

def t9_850() -> RT:
  RNode{3542, 3542, RTip{}, RNode{3633, 3633, RTip{}, RTip{}}}

def t9_834() -> RT:
  RNode{3076, 3076, RNode{2817, 2817, RNode{2748, 2748, RNode{2672, 2673, t9_835(), t9_836()}, RNode{2765, 2765, t9_837(), t9_838()}}, RNode{2901, 2902, RNode{2879, 2879, t9_839(), t9_840()}, RNode{3008, 3008, t9_841(), t9_842()}}}, RNode{3276, 3277, RNode{3157, 3158, RNode{3134, 3136, t9_843(), t9_844()}, RNode{3260, 3260, t9_845(), t9_846()}}, RNode{3426, 3427, RNode{3387, 3388, t9_847(), t9_848()}, RNode{3538, 3540, t9_849(), t9_850()}}}}

def t9_852() -> RT:
  RNode{3655, 3662, RTip{}, RTip{}}

def t9_853() -> RT:
  RNode{3764, 3772, RTip{}, RNode{3784, 3790, RTip{}, RTip{}}}

def t9_854() -> RT:
  RNode{3893, 3893, RTip{}, RNode{3895, 3895, RTip{}, RTip{}}}

def t9_855() -> RT:
  RNode{3953, 3966, RTip{}, RNode{3968, 3972, RTip{}, RTip{}}}

def t9_856() -> RT:
  RNode{3981, 3991, RTip{}, RTip{}}

def t9_857() -> RT:
  RNode{4038, 4038, RTip{}, RNode{4141, 4144, RTip{}, RTip{}}}

def t9_858() -> RT:
  RNode{4153, 4154, RTip{}, RNode{4157, 4158, RTip{}, RTip{}}}

def t9_859() -> RT:
  RNode{4190, 4192, RTip{}, RNode{4209, 4212, RTip{}, RTip{}}}

def t9_860() -> RT:
  RNode{4229, 4230, RTip{}, RTip{}}

def t9_861() -> RT:
  RNode{4253, 4253, RTip{}, RNode{4957, 4959, RTip{}, RTip{}}}

def t9_862() -> RT:
  RNode{5938, 5939, RTip{}, RNode{5970, 5971, RTip{}, RTip{}}}

def t9_863() -> RT:
  RNode{6068, 6069, RTip{}, RNode{6071, 6077, RTip{}, RTip{}}}

def t9_864() -> RT:
  RNode{6089, 6099, RTip{}, RNode{6109, 6109, RTip{}, RTip{}}}

def t9_865() -> RT:
  RNode{6159, 6159, RTip{}, RNode{6277, 6278, RTip{}, RTip{}}}

def t9_866() -> RT:
  RNode{6432, 6434, RTip{}, RNode{6439, 6440, RTip{}, RTip{}}}

def t9_867() -> RT:
  RNode{6457, 6459, RTip{}, RNode{6679, 6680, RTip{}, RTip{}}}

def t9_851() -> RT:
  RNode{4226, 4226, RNode{3974, 3975, RNode{3864, 3865, RNode{3761, 3761, t9_852(), t9_853()}, RNode{3897, 3897, t9_854(), t9_855()}}, RNode{4146, 4151, RNode{3993, 4028, t9_856(), t9_857()}, RNode{4184, 4185, t9_858(), t9_859()}}}, RNode{6086, 6086, RNode{5906, 5908, RNode{4237, 4237, t9_860(), t9_861()}, RNode{6002, 6003, t9_862(), t9_863()}}, RNode{6313, 6313, RNode{6155, 6157, t9_864(), t9_865()}, RNode{6450, 6450, t9_866(), t9_867()}}}}

def t9_869() -> RT:
  RNode{6742, 6742, RTip{}, RTip{}}

def t9_870() -> RT:
  RNode{6752, 6752, RTip{}, RNode{6754, 6754, RTip{}, RTip{}}}

def t9_871() -> RT:
  RNode{6771, 6780, RTip{}, RNode{6783, 6783, RTip{}, RTip{}}}

def t9_872() -> RT:
  RNode{6847, 6862, RTip{}, RNode{6912, 6915, RTip{}, RTip{}}}

def t9_873() -> RT:
  RNode{6966, 6970, RTip{}, RTip{}}

def t9_874() -> RT:
  RNode{6978, 6978, RTip{}, RNode{7019, 7027, RTip{}, RTip{}}}

def t9_875() -> RT:
  RNode{7074, 7077, RTip{}, RNode{7080, 7081, RTip{}, RTip{}}}

def t9_876() -> RT:
  RNode{7142, 7142, RTip{}, RNode{7144, 7145, RTip{}, RTip{}}}

def t9_877() -> RT:
  RNode{7151, 7153, RTip{}, RTip{}}

def t9_878() -> RT:
  RNode{7222, 7223, RTip{}, RNode{7376, 7378, RTip{}, RTip{}}}

def t9_879() -> RT:
  RNode{7394, 7400, RTip{}, RNode{7405, 7405, RTip{}, RTip{}}}

def t9_880() -> RT:
  RNode{7416, 7417, RTip{}, RNode{7616, 7679, RTip{}, RTip{}}}

def t9_881() -> RT:
  RNode{8417, 8417, RTip{}, RNode{8421, 8432, RTip{}, RTip{}}}

def t9_882() -> RT:
  RNode{11647, 11647, RTip{}, RNode{11744, 11775, RTip{}, RTip{}}}

def t9_883() -> RT:
  RNode{12441, 12442, RTip{}, RNode{42607, 42607, RTip{}, RTip{}}}

def t9_884() -> RT:
  RNode{42654, 42655, RTip{}, RNode{42736, 42737, RTip{}, RTip{}}}

def t9_868() -> RT:
  RNode{7149, 7149, RNode{6964, 6964, RNode{6757, 6764, RNode{6744, 6750, t9_869(), t9_870()}, RNode{6832, 6845, t9_871(), t9_872()}}, RNode{7040, 7041, RNode{6972, 6972, t9_873(), t9_874()}, RNode{7083, 7085, t9_875(), t9_876()}}}, RNode{8400, 8412, RNode{7380, 7392, RNode{7212, 7219, t9_877(), t9_878()}, RNode{7412, 7412, t9_879(), t9_880()}}, RNode{12330, 12333, RNode{11503, 11505, t9_881(), t9_882()}, RNode{42612, 42621, t9_883(), t9_884()}}}}

def t9_886() -> RT:
  RNode{43014, 43014, RTip{}, RTip{}}

def t9_887() -> RT:
  RNode{43045, 43046, RTip{}, RNode{43052, 43052, RTip{}, RTip{}}}

def t9_888() -> RT:
  RNode{43232, 43249, RTip{}, RNode{43263, 43263, RTip{}, RTip{}}}

def t9_889() -> RT:
  RNode{43335, 43345, RTip{}, RNode{43392, 43394, RTip{}, RTip{}}}

def t9_890() -> RT:
  RNode{43446, 43449, RTip{}, RTip{}}

def t9_891() -> RT:
  RNode{43493, 43493, RTip{}, RNode{43561, 43566, RTip{}, RTip{}}}

def t9_892() -> RT:
  RNode{43573, 43574, RTip{}, RNode{43587, 43587, RTip{}, RTip{}}}

def t9_893() -> RT:
  RNode{43644, 43644, RTip{}, RNode{43696, 43696, RTip{}, RTip{}}}

def t9_894() -> RT:
  RNode{43703, 43704, RTip{}, RTip{}}

def t9_895() -> RT:
  RNode{43713, 43713, RTip{}, RNode{43756, 43757, RTip{}, RTip{}}}

def t9_896() -> RT:
  RNode{44005, 44005, RTip{}, RNode{44008, 44008, RTip{}, RTip{}}}

def t9_897() -> RT:
  RNode{64286, 64286, RTip{}, RNode{65024, 65039, RTip{}, RTip{}}}

def t9_898() -> RT:
  RNode{66045, 66045, RTip{}, RTip{}}

def t9_899() -> RT:
  RNode{66422, 66426, RTip{}, RNode{68097, 68099, RTip{}, RTip{}}}

def t9_900() -> RT:
  RNode{68108, 68111, RTip{}, RNode{68152, 68154, RTip{}, RTip{}}}

def t9_901() -> RT:
  RNode{68325, 68326, RTip{}, RNode{68900, 68903, RTip{}, RTip{}}}

def t9_885() -> RT:
  RNode{43698, 43700, RNode{43443, 43443, RNode{43204, 43205, RNode{43019, 43019, t9_886(), t9_887()}, RNode{43302, 43309, t9_888(), t9_889()}}, RNode{43569, 43570, RNode{43452, 43453, t9_890(), t9_891()}, RNode{43596, 43596, t9_892(), t9_893()}}}, RNode{65056, 65071, RNode{43766, 43766, RNode{43710, 43711, t9_894(), t9_895()}, RNode{44013, 44013, t9_896(), t9_897()}}, RNode{68101, 68102, RNode{66272, 66272, t9_898(), t9_899()}, RNode{68159, 68159, t9_900(), t9_901()}}}}

def t9_903() -> RT:
  RNode{69291, 69292, RTip{}, RTip{}}

def t9_904() -> RT:
  RNode{69446, 69456, RTip{}, RNode{69506, 69509, RTip{}, RTip{}}}

def t9_905() -> RT:
  RNode{69688, 69702, RTip{}, RNode{69744, 69744, RTip{}, RTip{}}}

def t9_906() -> RT:
  RNode{69759, 69761, RTip{}, RNode{69811, 69814, RTip{}, RTip{}}}

def t9_907() -> RT:
  RNode{69826, 69826, RTip{}, RTip{}}

def t9_908() -> RT:
  RNode{69927, 69931, RTip{}, RNode{69933, 69940, RTip{}, RTip{}}}

def t9_909() -> RT:
  RNode{70016, 70017, RTip{}, RNode{70070, 70078, RTip{}, RTip{}}}

def t9_910() -> RT:
  RNode{70095, 70095, RTip{}, RNode{70191, 70193, RTip{}, RTip{}}}

def t9_911() -> RT:
  RNode{70198, 70199, RTip{}, RTip{}}

def t9_912() -> RT:
  RNode{70209, 70209, RTip{}, RNode{70367, 70367, RTip{}, RTip{}}}

def t9_913() -> RT:
  RNode{70400, 70401, RTip{}, RNode{70459, 70460, RTip{}, RTip{}}}

def t9_914() -> RT:
  RNode{70502, 70508, RTip{}, RNode{70512, 70516, RTip{}, RTip{}}}

def t9_915() -> RT:
  RNode{70606, 70606, RTip{}, RNode{70608, 70608, RTip{}, RTip{}}}

def t9_916() -> RT:
  RNode{70625, 70626, RTip{}, RNode{70712, 70719, RTip{}, RTip{}}}

def t9_917() -> RT:
  RNode{70726, 70726, RTip{}, RNode{70750, 70750, RTip{}, RTip{}}}

def t9_918() -> RT:
  RNode{70842, 70842, RTip{}, RNode{70847, 70848, RTip{}, RTip{}}}

def t9_902() -> RT:
  RNode{70196, 70196, RNode{69817, 69818, RNode{69633, 69633, RNode{69372, 69375, t9_903(), t9_904()}, RNode{69747, 69748, t9_905(), t9_906()}}, RNode{70003, 70003, RNode{69888, 69890, t9_907(), t9_908()}, RNode{70089, 70092, t9_909(), t9_910()}}}, RNode{70587, 70592, RNode{70371, 70378, RNode{70206, 70206, t9_911(), t9_912()}, RNode{70464, 70464, t9_913(), t9_914()}}, RNode{70722, 70724, RNode{70610, 70610, t9_915(), t9_916()}, RNode{70835, 70840, t9_917(), t9_918()}}}}

def t9_920() -> RT:
  RNode{71090, 71093, RTip{}, RTip{}}

def t9_921() -> RT:
  RNode{71103, 71104, RTip{}, RNode{71132, 71133, RTip{}, RTip{}}}

def t9_922() -> RT:
  RNode{71229, 71229, RTip{}, RNode{71231, 71232, RTip{}, RTip{}}}

def t9_923() -> RT:
  RNode{71341, 71341, RTip{}, RNode{71344, 71349, RTip{}, RTip{}}}

def t9_924() -> RT:
  RNode{71453, 71453, RTip{}, RTip{}}

def t9_925() -> RT:
  RNode{71458, 71461, RTip{}, RNode{71463, 71467, RTip{}, RTip{}}}

def t9_926() -> RT:
  RNode{71737, 71738, RTip{}, RNode{71995, 71996, RTip{}, RTip{}}}

def t9_927() -> RT:
  RNode{72003, 72003, RTip{}, RNode{72148, 72151, RTip{}, RTip{}}}

def t9_928() -> RT:
  RNode{72160, 72160, RTip{}, RTip{}}

def t9_929() -> RT:
  RNode{72243, 72248, RTip{}, RNode{72251, 72254, RTip{}, RTip{}}}

def t9_930() -> RT:
  RNode{72273, 72278, RTip{}, RNode{72281, 72283, RTip{}, RTip{}}}

def t9_931() -> RT:
  RNode{72344, 72345, RTip{}, RNode{72752, 72758, RTip{}, RTip{}}}

def t9_932() -> RT:
  RNode{72767, 72767, RTip{}, RNode{72850, 72871, RTip{}, RTip{}}}

def t9_933() -> RT:
  RNode{72882, 72883, RTip{}, RNode{72885, 72886, RTip{}, RTip{}}}

def t9_934() -> RT:
  RNode{73018, 73018, RTip{}, RNode{73020, 73021, RTip{}, RTip{}}}

def t9_935() -> RT:
  RNode{73031, 73031, RTip{}, RNode{73104, 73105, RTip{}, RTip{}}}

def t9_919() -> RT:
  RNode{72154, 72155, RNode{71351, 71351, RNode{71219, 71226, RNode{71100, 71101, t9_920(), t9_921()}, RNode{71339, 71339, t9_922(), t9_923()}}, RNode{71727, 71735, RNode{71455, 71455, t9_924(), t9_925()}, RNode{71998, 71998, t9_926(), t9_927()}}}, RNode{72760, 72765, RNode{72263, 72263, RNode{72193, 72202, t9_928(), t9_929()}, RNode{72330, 72342, t9_930(), t9_931()}}, RNode{73009, 73014, RNode{72874, 72880, t9_932(), t9_933()}, RNode{73023, 73029, t9_934(), t9_935()}}}}

def t9_937() -> RT:
  RNode{73111, 73111, RTip{}, RTip{}}

def t9_938() -> RT:
  RNode{73472, 73473, RTip{}, RNode{73526, 73530, RTip{}, RTip{}}}

def t9_939() -> RT:
  RNode{73538, 73538, RTip{}, RNode{73562, 73562, RTip{}, RTip{}}}

def t9_940() -> RT:
  RNode{78919, 78933, RTip{}, RNode{90398, 90409, RTip{}, RTip{}}}

def t9_941() -> RT:
  RNode{92912, 92916, RTip{}, RTip{}}

def t9_942() -> RT:
  RNode{94031, 94031, RTip{}, RNode{94095, 94098, RTip{}, RTip{}}}

def t9_943() -> RT:
  RNode{113821, 113822, RTip{}, RNode{118528, 118573, RTip{}, RTip{}}}

def t9_944() -> RT:
  RNode{119143, 119145, RTip{}, RNode{119163, 119170, RTip{}, RTip{}}}

def t9_945() -> RT:
  RNode{119210, 119213, RTip{}, RTip{}}

def t9_946() -> RT:
  RNode{121344, 121398, RTip{}, RNode{121403, 121452, RTip{}, RTip{}}}

def t9_947() -> RT:
  RNode{121476, 121476, RTip{}, RNode{121499, 121503, RTip{}, RTip{}}}

def t9_948() -> RT:
  RNode{122880, 122886, RTip{}, RNode{122888, 122904, RTip{}, RTip{}}}

def t9_949() -> RT:
  RNode{122915, 122916, RTip{}, RNode{122918, 122922, RTip{}, RTip{}}}

def t9_950() -> RT:
  RNode{123184, 123190, RTip{}, RNode{123566, 123566, RTip{}, RTip{}}}

def t9_951() -> RT:
  RNode{124140, 124143, RTip{}, RNode{124398, 124399, RTip{}, RTip{}}}

def t9_952() -> RT:
  RNode{125252, 125258, RTip{}, RNode{917760, 917999, RTip{}, RTip{}}}

def t9_936() -> RT:
  RNode{119173, 119179, RNode{90413, 90415, RNode{73536, 73536, RNode{73459, 73460, t9_937(), t9_938()}, RNode{78912, 78912, t9_939(), t9_940()}}, RNode{94180, 94180, RNode{92976, 92982, t9_941(), t9_942()}, RNode{118576, 118598, t9_943(), t9_944()}}}, RNode{122907, 122913, RNode{121461, 121461, RNode{119362, 119364, t9_945(), t9_946()}, RNode{121505, 121519, t9_947(), t9_948()}}, RNode{123628, 123631, RNode{123023, 123023, t9_949(), t9_950()}, RNode{125136, 125142, t9_951(), t9_952()}}}}

def t9() -> RT:
  RNode{43010, 43010, RNode{3636, 3642, RNode{2635, 2637, t9_817(), t9_834()}, RNode{6683, 6683, t9_851(), t9_868()}}, RNode{70850, 70851, RNode{68969, 68973, t9_885(), t9_902()}, RNode{73109, 73109, t9_919(), t9_936()}}}

def t9ia() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def t9na() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def up_9(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t9(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t9(), False{}, t9ia(), RTip{}}
        case True{}:
          UP{t9(), True{}, t9na(), RTip{}}

# \p{Mc}: 190 ranges
def t10_954() -> RT:
  RNode{2377, 2380, RTip{}, RTip{}}

def t10_955() -> RT:
  RNode{2494, 2496, RTip{}, RTip{}}

def t10_956() -> RT:
  RNode{2519, 2519, RTip{}, RTip{}}

def t10_957() -> RT:
  RNode{2691, 2691, RTip{}, RTip{}}

def t10_958() -> RT:
  RNode{2763, 2764, RTip{}, RTip{}}

def t10_959() -> RT:
  RNode{2880, 2880, RTip{}, RTip{}}

def t10_960() -> RT:
  RNode{2903, 2903, RTip{}, RTip{}}

def t10_953() -> RT:
  RNode{2563, 2563, RNode{2382, 2383, RNode{2363, 2363, RNode{2307, 2307, RTip{}, RTip{}}, RNode{2366, 2368, RTip{}, t10_954()}}, RNode{2503, 2504, RNode{2434, 2435, RTip{}, t10_955()}, RNode{2507, 2508, RTip{}, t10_956()}}}, RNode{2818, 2819, RNode{2750, 2752, RNode{2622, 2624, RTip{}, t10_957()}, RNode{2761, 2761, RTip{}, t10_958()}}, RNode{2887, 2888, RNode{2878, 2878, RTip{}, t10_959()}, RNode{2891, 2892, RTip{}, t10_960()}}}}

def t10_962() -> RT:
  RNode{3014, 3016, RTip{}, RTip{}}

def t10_963() -> RT:
  RNode{3073, 3075, RTip{}, RTip{}}

def t10_964() -> RT:
  RNode{3262, 3262, RTip{}, RTip{}}

def t10_965() -> RT:
  RNode{3274, 3275, RTip{}, RTip{}}

def t10_966() -> RT:
  RNode{3330, 3331, RTip{}, RTip{}}

def t10_967() -> RT:
  RNode{3402, 3404, RTip{}, RTip{}}

def t10_968() -> RT:
  RNode{3535, 3537, RTip{}, RTip{}}

def t10_969() -> RT:
  RNode{3902, 3903, RTip{}, RTip{}}

def t10_961() -> RT:
  RNode{3285, 3286, RNode{3137, 3140, RNode{3018, 3020, RNode{3009, 3010, RTip{}, t10_962()}, RNode{3031, 3031, RTip{}, t10_963()}}, RNode{3264, 3268, RNode{3202, 3203, RTip{}, t10_964()}, RNode{3271, 3272, RTip{}, t10_965()}}}, RNode{3415, 3415, RNode{3390, 3392, RNode{3315, 3315, RTip{}, t10_966()}, RNode{3398, 3400, RTip{}, t10_967()}}, RNode{3544, 3551, RNode{3458, 3459, RTip{}, t10_968()}, RNode{3570, 3571, RTip{}, t10_969()}}}}

def t10_971() -> RT:
  RNode{4145, 4145, RTip{}, RTip{}}

def t10_972() -> RT:
  RNode{4182, 4183, RTip{}, RTip{}}

def t10_973() -> RT:
  RNode{4227, 4228, RTip{}, RTip{}}

def t10_974() -> RT:
  RNode{4250, 4252, RTip{}, RTip{}}

def t10_975() -> RT:
  RNode{6070, 6070, RTip{}, RTip{}}

def t10_976() -> RT:
  RNode{6435, 6438, RTip{}, RTip{}}

def t10_977() -> RT:
  RNode{6451, 6456, RTip{}, RTip{}}

def t10_978() -> RT:
  RNode{6743, 6743, RTip{}, RTip{}}

def t10_970() -> RT:
  RNode{5909, 5909, RNode{4194, 4196, RNode{4152, 4152, RNode{4139, 4140, RTip{}, t10_971()}, RNode{4155, 4156, RTip{}, t10_972()}}, RNode{4231, 4236, RNode{4199, 4205, RTip{}, t10_973()}, RNode{4239, 4239, RTip{}, t10_974()}}}, RNode{6441, 6443, RNode{6078, 6085, RNode{5940, 5940, RTip{}, t10_975()}, RNode{6087, 6088, RTip{}, t10_976()}}, RNode{6681, 6682, RNode{6448, 6449, RTip{}, t10_977()}, RNode{6741, 6741, RTip{}, t10_978()}}}}

def t10_980() -> RT:
  RNode{6765, 6770, RTip{}, RTip{}}

def t10_981() -> RT:
  RNode{6971, 6971, RTip{}, RTip{}}

def t10_982() -> RT:
  RNode{7042, 7042, RTip{}, RTip{}}

def t10_983() -> RT:
  RNode{7082, 7082, RTip{}, RTip{}}

def t10_984() -> RT:
  RNode{7150, 7150, RTip{}, RTip{}}

def t10_985() -> RT:
  RNode{7220, 7221, RTip{}, RTip{}}

def t10_986() -> RT:
  RNode{12334, 12335, RTip{}, RTip{}}

def t10_987() -> RT:
  RNode{43136, 43137, RTip{}, RTip{}}

def t10_979() -> RT:
  RNode{7143, 7143, RNode{6973, 6977, RNode{6916, 6916, RNode{6755, 6756, RTip{}, t10_980()}, RNode{6965, 6965, RTip{}, t10_981()}}, RNode{7073, 7073, RNode{6979, 6980, RTip{}, t10_982()}, RNode{7078, 7079, RTip{}, t10_983()}}}, RNode{7393, 7393, RNode{7154, 7155, RNode{7146, 7148, RTip{}, t10_984()}, RNode{7204, 7211, RTip{}, t10_985()}}, RNode{43043, 43044, RNode{7415, 7415, RTip{}, t10_986()}, RNode{43047, 43047, RTip{}, t10_987()}}}}

def t10_989() -> RT:
  RNode{43395, 43395, RTip{}, RTip{}}

def t10_990() -> RT:
  RNode{43454, 43456, RTip{}, RTip{}}

def t10_991() -> RT:
  RNode{43597, 43597, RTip{}, RTip{}}

def t10_992() -> RT:
  RNode{43755, 43755, RTip{}, RTip{}}

def t10_993() -> RT:
  RNode{44003, 44004, RTip{}, RTip{}}

def t10_994() -> RT:
  RNode{44012, 44012, RTip{}, RTip{}}

def t10_995() -> RT:
  RNode{69762, 69762, RTip{}, RTip{}}

def t10_996() -> RT:
  RNode{69932, 69932, RTip{}, RTip{}}

def t10_988() -> RT:
  RNode{43758, 43759, RNode{43567, 43568, RNode{43444, 43445, RNode{43346, 43347, RTip{}, t10_989()}, RNode{43450, 43451, RTip{}, t10_990()}}, RNode{43643, 43643, RNode{43571, 43572, RTip{}, t10_991()}, RNode{43645, 43645, RTip{}, t10_992()}}}, RNode{69632, 69632, RNode{44006, 44007, RNode{43765, 43765, RTip{}, t10_993()}, RNode{44009, 44010, RTip{}, t10_994()}}, RNode{69808, 69810, RNode{69634, 69634, RTip{}, t10_995()}, RNode{69815, 69816, RTip{}, t10_996()}}}}

def t10_998() -> RT:
  RNode{70067, 70069, RTip{}, RTip{}}

def t10_999() -> RT:
  RNode{70188, 70190, RTip{}, RTip{}}

def t10_1000() -> RT:
  RNode{70368, 70370, RTip{}, RTip{}}

def t10_1001() -> RT:
  RNode{70465, 70468, RTip{}, RTip{}}

def t10_1002() -> RT:
  RNode{70487, 70487, RTip{}, RTip{}}

def t10_1003() -> RT:
  RNode{70594, 70594, RTip{}, RTip{}}

def t10_1004() -> RT:
  RNode{70604, 70605, RTip{}, RTip{}}

def t10_1005() -> RT:
  RNode{70720, 70721, RTip{}, RTip{}}

def t10_997() -> RT:
  RNode{70471, 70472, RNode{70194, 70195, RNode{70079, 70080, RNode{70018, 70018, RTip{}, t10_998()}, RNode{70094, 70094, RTip{}, t10_999()}}, RNode{70402, 70403, RNode{70197, 70197, RTip{}, t10_1000()}, RNode{70462, 70463, RTip{}, t10_1001()}}}, RNode{70597, 70597, RNode{70498, 70499, RNode{70475, 70477, RTip{}, t10_1002()}, RNode{70584, 70586, RTip{}, t10_1003()}}, RNode{70607, 70607, RNode{70599, 70602, RTip{}, t10_1004()}, RNode{70709, 70711, RTip{}, t10_1005()}}}}

def t10_1007() -> RT:
  RNode{70841, 70841, RTip{}, RTip{}}

def t10_1008() -> RT:
  RNode{71087, 71089, RTip{}, RTip{}}

def t10_1009() -> RT:
  RNode{71216, 71218, RTip{}, RTip{}}

def t10_1010() -> RT:
  RNode{71340, 71340, RTip{}, RTip{}}

def t10_1011() -> RT:
  RNode{71454, 71454, RTip{}, RTip{}}

def t10_1012() -> RT:
  RNode{71724, 71726, RTip{}, RTip{}}

def t10_1013() -> RT:
  RNode{71991, 71992, RTip{}, RTip{}}

def t10_1014() -> RT:
  RNode{72002, 72002, RTip{}, RTip{}}

def t10_1006() -> RT:
  RNode{71342, 71343, RNode{71096, 71099, RNode{70843, 70846, RNode{70832, 70834, RTip{}, t10_1007()}, RNode{70849, 70849, RTip{}, t10_1008()}}, RNode{71227, 71228, RNode{71102, 71102, RTip{}, t10_1009()}, RNode{71230, 71230, RTip{}, t10_1010()}}}, RNode{71736, 71736, RNode{71456, 71457, RNode{71350, 71350, RTip{}, t10_1011()}, RNode{71462, 71462, RTip{}, t10_1012()}}, RNode{71997, 71997, RNode{71984, 71989, RTip{}, t10_1013()}, RNode{72000, 72000, RTip{}, t10_1014()}}}}

def t10_1016() -> RT:
  RNode{72164, 72164, RTip{}, RTip{}}

def t10_1017() -> RT:
  RNode{72343, 72343, RTip{}, RTip{}}

def t10_1018() -> RT:
  RNode{72873, 72873, RTip{}, RTip{}}

def t10_1019() -> RT:
  RNode{73098, 73102, RTip{}, RTip{}}

def t10_1020() -> RT:
  RNode{73461, 73462, RTip{}, RTip{}}

def t10_1021() -> RT:
  RNode{73534, 73535, RTip{}, RTip{}}

def t10_1022() -> RT:
  RNode{94033, 94087, RTip{}, RTip{}}

def t10_1023() -> RT:
  RNode{119149, 119154, RTip{}, RTip{}}

def t10_1015() -> RT:
  RNode{73107, 73108, RNode{72751, 72751, RNode{72249, 72249, RNode{72156, 72159, RTip{}, t10_1016()}, RNode{72279, 72280, RTip{}, t10_1017()}}, RNode{72881, 72881, RNode{72766, 72766, RTip{}, t10_1018()}, RNode{72884, 72884, RTip{}, t10_1019()}}}, RNode{73537, 73537, RNode{73475, 73475, RNode{73110, 73110, RTip{}, t10_1020()}, RNode{73524, 73525, RTip{}, t10_1021()}}, RNode{94192, 94193, RNode{90410, 90412, RTip{}, t10_1022()}, RNode{119141, 119142, RTip{}, t10_1023()}}}}

def t10() -> RT:
  RNode{43188, 43203, RNode{3967, 3967, RNode{3006, 3007, t10_953(), t10_961()}, RNode{6753, 6753, t10_970(), t10_979()}}, RNode{70725, 70725, RNode{69957, 69958, t10_988(), t10_997()}, RNode{72145, 72147, t10_1006(), t10_1015()}}}

def up_10(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t10(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t10(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t10(), True{}, RTip{}, RTip{}}

# \p{Me}: 5 ranges
def t11() -> RT:
  RNode{8413, 8416, RNode{1160, 1161, RTip{}, RNode{6846, 6846, RTip{}, RTip{}}}, RNode{8418, 8420, RTip{}, RNode{42608, 42610, RTip{}, RTip{}}}}

def up_11(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t11(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t11(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t11(), True{}, RTip{}, RTip{}}

# \p{N}: 144 ranges
def t12_1025() -> RT:
  RNode{2406, 2415, RTip{}, RTip{}}

def t12_1026() -> RT:
  RNode{3192, 3198, RTip{}, RTip{}}

def t12_1024() -> RT:
  RNode{2534, 2543, RNode{188, 190, RNode{178, 179, RNode{48, 57, RTip{}, RTip{}}, RNode{185, 185, RTip{}, RTip{}}}, RNode{1776, 1785, RNode{1632, 1641, RTip{}, RTip{}}, RNode{1984, 1993, RTip{}, t12_1025()}}}, RNode{2918, 2927, RNode{2662, 2671, RNode{2548, 2553, RTip{}, RTip{}}, RNode{2790, 2799, RTip{}, RTip{}}}, RNode{3046, 3058, RNode{2930, 2935, RTip{}, RTip{}}, RNode{3174, 3183, RTip{}, t12_1026()}}}}

def t12_1028() -> RT:
  RNode{4240, 4249, RTip{}, RTip{}}

def t12_1029() -> RT:
  RNode{6800, 6809, RTip{}, RTip{}}

def t12_1027() -> RT:
  RNode{4969, 4988, RNode{3664, 3673, RNode{3430, 3448, RNode{3416, 3422, RTip{}, RTip{}}, RNode{3558, 3567, RTip{}, RTip{}}}, RNode{3872, 3891, RNode{3792, 3801, RTip{}, RTip{}}, RNode{4160, 4169, RTip{}, t12_1028()}}}, RNode{6160, 6169, RNode{6112, 6121, RNode{5870, 5872, RTip{}, RTip{}}, RNode{6128, 6137, RTip{}, RTip{}}}, RNode{6608, 6618, RNode{6470, 6479, RTip{}, RTip{}}, RNode{6784, 6793, RTip{}, t12_1029()}}}}

def t12_1031() -> RT:
  RNode{8581, 8585, RTip{}, RTip{}}

def t12_1032() -> RT:
  RNode{12832, 12841, RTip{}, RTip{}}

def t12_1030() -> RT:
  RNode{9312, 9371, RNode{8304, 8304, RNode{7232, 7241, RNode{7088, 7097, RTip{}, RTip{}}, RNode{7248, 7257, RTip{}, RTip{}}}, RNode{8320, 8329, RNode{8308, 8313, RTip{}, RTip{}}, RNode{8528, 8578, RTip{}, t12_1031()}}}, RNode{12295, 12295, RNode{10102, 10131, RNode{9450, 9471, RTip{}, RTip{}}, RNode{11517, 11517, RTip{}, RTip{}}}, RNode{12344, 12346, RNode{12321, 12329, RTip{}, RTip{}}, RNode{12690, 12693, RTip{}, t12_1032()}}}}

def t12_1034() -> RT:
  RNode{43264, 43273, RTip{}, RTip{}}

def t12_1035() -> RT:
  RNode{66273, 66299, RTip{}, RTip{}}

def t12_1033() -> RT:
  RNode{43472, 43481, RNode{42528, 42537, RNode{12928, 12937, RNode{12881, 12895, RTip{}, RTip{}}, RNode{12977, 12991, RTip{}, RTip{}}}, RNode{43056, 43061, RNode{42726, 42735, RTip{}, RTip{}}, RNode{43216, 43225, RTip{}, t12_1034()}}}, RNode{65296, 65305, RNode{43600, 43609, RNode{43504, 43513, RTip{}, RTip{}}, RNode{44016, 44025, RTip{}, RTip{}}}, RNode{65856, 65912, RNode{65799, 65843, RTip{}, RTip{}}, RNode{65930, 65931, RTip{}, t12_1035()}}}}

def t12_1037() -> RT:
  RNode{67835, 67839, RTip{}, RTip{}}

def t12_1038() -> RT:
  RNode{68440, 68447, RTip{}, RTip{}}

def t12_1036() -> RT:
  RNode{67862, 67867, RNode{66720, 66729, RNode{66378, 66378, RNode{66369, 66369, RTip{}, RTip{}}, RNode{66513, 66517, RTip{}, RTip{}}}, RNode{67705, 67711, RNode{67672, 67679, RTip{}, RTip{}}, RNode{67751, 67759, RTip{}, t12_1037()}}}, RNode{68160, 68168, RNode{68032, 68047, RNode{68028, 68029, RTip{}, RTip{}}, RNode{68050, 68095, RTip{}, RTip{}}}, RNode{68253, 68255, RNode{68221, 68222, RTip{}, RTip{}}, RNode{68331, 68335, RTip{}, t12_1038()}}}}

def t12_1040() -> RT:
  RNode{69573, 69579, RTip{}, RTip{}}

def t12_1041() -> RT:
  RNode{71248, 71257, RTip{}, RTip{}}

def t12_1039() -> RT:
  RNode{69714, 69743, RNode{68928, 68937, RNode{68858, 68863, RNode{68521, 68527, RTip{}, RTip{}}, RNode{68912, 68921, RTip{}, RTip{}}}, RNode{69405, 69414, RNode{69216, 69246, RTip{}, RTip{}}, RNode{69457, 69460, RTip{}, t12_1040()}}}, RNode{70113, 70132, RNode{69942, 69951, RNode{69872, 69881, RTip{}, RTip{}}, RNode{70096, 70105, RTip{}, RTip{}}}, RNode{70736, 70745, RNode{70384, 70393, RTip{}, RTip{}}, RNode{70864, 70873, RTip{}, t12_1041()}}}}

def t12_1043() -> RT:
  RNode{73120, 73129, RTip{}, RTip{}}

def t12_1044() -> RT:
  RNode{93552, 93561, RTip{}, RTip{}}

def t12_1042() -> RT:
  RNode{73552, 73561, RNode{72016, 72025, RNode{71472, 71483, RNode{71376, 71395, RTip{}, RTip{}}, RNode{71904, 71922, RTip{}, RTip{}}}, RNode{72784, 72812, RNode{72688, 72697, RTip{}, RTip{}}, RNode{73040, 73049, RTip{}, t12_1043()}}}, RNode{92768, 92777, RNode{74752, 74862, RNode{73664, 73684, RTip{}, RTip{}}, RNode{90416, 90425, RTip{}, RTip{}}}, RNode{93008, 93017, RNode{92864, 92873, RTip{}, RTip{}}, RNode{93019, 93025, RTip{}, t12_1044()}}}}

def t12_1046() -> RT:
  RNode{124144, 124153, RTip{}, RTip{}}

def t12_1047() -> RT:
  RNode{126125, 126127, RTip{}, RTip{}}

def t12_1048() -> RT:
  RNode{130032, 130041, RTip{}, RTip{}}

def t12_1045() -> RT:
  RNode{124401, 124410, RNode{119648, 119672, RNode{119488, 119507, RNode{118000, 118009, RTip{}, RTip{}}, RNode{119520, 119539, RTip{}, RTip{}}}, RNode{123200, 123209, RNode{120782, 120831, RTip{}, RTip{}}, RNode{123632, 123641, RTip{}, t12_1046()}}}, RNode{126129, 126132, RNode{125264, 125273, RNode{125127, 125135, RTip{}, RTip{}}, RNode{126065, 126123, RTip{}, t12_1047()}}, RNode{126255, 126269, RNode{126209, 126253, RTip{}, RTip{}}, RNode{127232, 127244, RTip{}, t12_1048()}}}}

def t12() -> RT:
  RNode{66336, 66339, RNode{6992, 7001, RNode{3302, 3311, t12_1024(), t12_1027()}, RNode{12872, 12879, t12_1030(), t12_1033()}}, RNode{71360, 71369, RNode{68472, 68479, t12_1036(), t12_1039()}, RNode{93824, 93846, t12_1042(), t12_1045()}}}

def up_12(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t12(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t12(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t12(), True{}, RTip{}, RTip{}}

# \p{Nd}: 71 ranges
def t13_1049() -> RT:
  RNode{1984, 1993, RNode{1632, 1641, RNode{48, 57, RTip{}, RTip{}}, RNode{1776, 1785, RTip{}, RTip{}}}, RNode{2534, 2543, RNode{2406, 2415, RTip{}, RTip{}}, RNode{2662, 2671, RTip{}, RNode{2790, 2799, RTip{}, RTip{}}}}}

def t13_1050() -> RT:
  RNode{3430, 3439, RNode{3174, 3183, RNode{3046, 3055, RTip{}, RTip{}}, RNode{3302, 3311, RTip{}, RTip{}}}, RNode{3664, 3673, RNode{3558, 3567, RTip{}, RTip{}}, RNode{3792, 3801, RTip{}, RNode{3872, 3881, RTip{}, RTip{}}}}}

def t13_1051() -> RT:
  RNode{6470, 6479, RNode{6112, 6121, RNode{4240, 4249, RTip{}, RTip{}}, RNode{6160, 6169, RTip{}, RTip{}}}, RNode{6784, 6793, RNode{6608, 6617, RTip{}, RTip{}}, RNode{6800, 6809, RTip{}, RNode{6992, 7001, RTip{}, RTip{}}}}}

def t13_1052() -> RT:
  RNode{43216, 43225, RNode{7248, 7257, RNode{7232, 7241, RTip{}, RTip{}}, RNode{42528, 42537, RTip{}, RTip{}}}, RNode{43472, 43481, RNode{43264, 43273, RTip{}, RTip{}}, RNode{43504, 43513, RTip{}, RNode{43600, 43609, RTip{}, RTip{}}}}}

def t13_1053() -> RT:
  RNode{68928, 68937, RNode{66720, 66729, RNode{65296, 65305, RTip{}, RTip{}}, RNode{68912, 68921, RTip{}, RTip{}}}, RNode{69872, 69881, RNode{69734, 69743, RTip{}, RTip{}}, RNode{69942, 69951, RTip{}, RNode{70096, 70105, RTip{}, RTip{}}}}}

def t13_1054() -> RT:
  RNode{71360, 71369, RNode{70864, 70873, RNode{70736, 70745, RTip{}, RTip{}}, RNode{71248, 71257, RTip{}, RTip{}}}, RNode{71472, 71481, RNode{71376, 71395, RTip{}, RTip{}}, RNode{71904, 71913, RTip{}, RNode{72016, 72025, RTip{}, RTip{}}}}}

def t13_1055() -> RT:
  RNode{73552, 73561, RNode{73040, 73049, RNode{72784, 72793, RTip{}, RTip{}}, RNode{73120, 73129, RTip{}, RTip{}}}, RNode{92768, 92777, RNode{90416, 90425, RTip{}, RTip{}}, RNode{92864, 92873, RTip{}, RNode{93008, 93017, RTip{}, RTip{}}}}}

def t13_1056() -> RT:
  RNode{123632, 123641, RNode{120782, 120831, RNode{118000, 118009, RTip{}, RTip{}}, RNode{123200, 123209, RTip{}, RTip{}}}, RNode{124401, 124410, RNode{124144, 124153, RTip{}, RTip{}}, RNode{125264, 125273, RTip{}, RNode{130032, 130041, RTip{}, RTip{}}}}}

def t13() -> RT:
  RNode{44016, 44025, RNode{4160, 4169, RNode{2918, 2927, t13_1049(), t13_1050()}, RNode{7088, 7097, t13_1051(), t13_1052()}}, RNode{72688, 72697, RNode{70384, 70393, t13_1053(), t13_1054()}, RNode{93552, 93561, t13_1055(), t13_1056()}}}

def up_13(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t13(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t13(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t13(), True{}, RTip{}, RTip{}}

# \p{Nl}: 12 ranges
def t14_1057() -> RT:
  RNode{8544, 8578, RTip{}, RTip{}}

def t14_1058() -> RT:
  RNode{12321, 12329, RTip{}, RTip{}}

def t14_1059() -> RT:
  RNode{65856, 65908, RTip{}, RTip{}}

def t14_1060() -> RT:
  RNode{66378, 66378, RTip{}, RTip{}}

def t14_1061() -> RT:
  RNode{74752, 74862, RTip{}, RTip{}}

def t14() -> RT:
  RNode{12344, 12346, RNode{8581, 8584, RNode{5870, 5872, RTip{}, t14_1057()}, RNode{12295, 12295, RTip{}, t14_1058()}}, RNode{66369, 66369, RNode{42726, 42735, RTip{}, t14_1059()}, RNode{66513, 66517, t14_1060(), t14_1061()}}}

def up_14(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t14(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t14(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t14(), True{}, RTip{}, RTip{}}

# \p{No}: 72 ranges
def t15_1062() -> RT:
  RNode{2548, 2553, RNode{185, 185, RNode{178, 179, RTip{}, RTip{}}, RNode{188, 190, RTip{}, RTip{}}}, RNode{3056, 3058, RNode{2930, 2935, RTip{}, RTip{}}, RNode{3192, 3198, RTip{}, RNode{3416, 3422, RTip{}, RTip{}}}}}

def t15_1063() -> RT:
  RNode{6618, 6618, RNode{4969, 4988, RNode{3882, 3891, RTip{}, RTip{}}, RNode{6128, 6137, RTip{}, RTip{}}}, RNode{8308, 8313, RNode{8304, 8304, RTip{}, RTip{}}, RNode{8320, 8329, RTip{}, RNode{8528, 8543, RTip{}, RTip{}}}}}

def t15_1064() -> RT:
  RNode{11517, 11517, RNode{9450, 9471, RNode{9312, 9371, RTip{}, RTip{}}, RNode{10102, 10131, RTip{}, RTip{}}}, RNode{12832, 12841, RNode{12690, 12693, RTip{}, RTip{}}, RNode{12872, 12879, RTip{}, RNode{12881, 12895, RTip{}, RTip{}}}}}

def t15_1065() -> RT:
  RNode{65909, 65912, RNode{43056, 43061, RNode{12977, 12991, RTip{}, RTip{}}, RNode{65799, 65843, RTip{}, RTip{}}}, RNode{66273, 66299, RNode{65930, 65931, RTip{}, RTip{}}, RNode{66336, 66339, RTip{}, RNode{67672, 67679, RTip{}, RTip{}}}}}

def t15_1066() -> RT:
  RNode{68028, 68029, RNode{67835, 67839, RNode{67751, 67759, RTip{}, RTip{}}, RNode{67862, 67867, RTip{}, RTip{}}}, RNode{68050, 68095, RNode{68032, 68047, RTip{}, RTip{}}, RNode{68160, 68168, RTip{}, RNode{68221, 68222, RTip{}, RTip{}}}}}

def t15_1067() -> RT:
  RNode{68521, 68527, RNode{68440, 68447, RNode{68331, 68335, RTip{}, RTip{}}, RNode{68472, 68479, RTip{}, RTip{}}}, RNode{69216, 69246, RNode{68858, 68863, RTip{}, RTip{}}, RNode{69405, 69414, RTip{}, RNode{69457, 69460, RTip{}, RTip{}}}}}

def t15_1068() -> RT:
  RNode{71914, 71922, RNode{70113, 70132, RNode{69714, 69733, RTip{}, RTip{}}, RNode{71482, 71483, RTip{}, RTip{}}}, RNode{73664, 73684, RNode{72794, 72812, RTip{}, RTip{}}, RNode{93019, 93025, RTip{}, RNode{93824, 93846, RTip{}, RTip{}}}}}

def t15_1069() -> RT:
  RNode{126125, 126127, RNode{119648, 119672, RNode{119520, 119539, RTip{}, RTip{}}, RNode{125127, 125135, RTip{}, RNode{126065, 126123, RTip{}, RTip{}}}}, RNode{126209, 126253, RNode{126129, 126132, RTip{}, RTip{}}, RNode{126255, 126269, RTip{}, RNode{127232, 127244, RTip{}, RTip{}}}}}

def t15() -> RT:
  RNode{67705, 67711, RNode{8585, 8585, RNode{3440, 3448, t15_1062(), t15_1063()}, RNode{12928, 12937, t15_1064(), t15_1065()}}, RNode{69573, 69579, RNode{68253, 68255, t15_1066(), t15_1067()}, RNode{119488, 119507, t15_1068(), t15_1069()}}}

def up_15(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t15(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t15(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t15(), True{}, RTip{}, RTip{}}

# \p{P}: 198 ranges
def t16_1071() -> RT:
  RNode{37, 42, RTip{}, RTip{}}

def t16_1072() -> RT:
  RNode{63, 64, RTip{}, RTip{}}

def t16_1073() -> RT:
  RNode{123, 123, RTip{}, RTip{}}

def t16_1074() -> RT:
  RNode{167, 167, RTip{}, RTip{}}

def t16_1075() -> RT:
  RNode{187, 187, RTip{}, RTip{}}

def t16_1076() -> RT:
  RNode{903, 903, RTip{}, RTip{}}

def t16_1077() -> RT:
  RNode{1470, 1470, RTip{}, RTip{}}

def t16_1078() -> RT:
  RNode{1478, 1478, RTip{}, RTip{}}

def t16_1070() -> RT:
  RNode{171, 171, RNode{91, 93, RNode{44, 47, RNode{33, 35, RTip{}, t16_1071()}, RNode{58, 59, RTip{}, t16_1072()}}, RNode{125, 125, RNode{95, 95, RTip{}, t16_1073()}, RNode{161, 161, RTip{}, t16_1074()}}}, RNode{1370, 1375, RNode{191, 191, RNode{182, 183, RTip{}, t16_1075()}, RNode{894, 894, RTip{}, t16_1076()}}, RNode{1472, 1472, RNode{1417, 1418, RTip{}, t16_1077()}, RNode{1475, 1475, RTip{}, t16_1078()}}}}

def t16_1080() -> RT:
  RNode{1548, 1549, RTip{}, RTip{}}

def t16_1081() -> RT:
  RNode{1642, 1645, RTip{}, RTip{}}

def t16_1082() -> RT:
  RNode{2039, 2041, RTip{}, RTip{}}

def t16_1083() -> RT:
  RNode{2404, 2405, RTip{}, RTip{}}

def t16_1084() -> RT:
  RNode{2678, 2678, RTip{}, RTip{}}

def t16_1085() -> RT:
  RNode{3204, 3204, RTip{}, RTip{}}

def t16_1086() -> RT:
  RNode{3674, 3675, RTip{}, RTip{}}

def t16_1087() -> RT:
  RNode{3860, 3860, RTip{}, RTip{}}

def t16_1088() -> RT:
  RNode{3973, 3973, RTip{}, RTip{}}

def t16_1079() -> RT:
  RNode{2416, 2416, RNode{1748, 1748, RNode{1563, 1563, RNode{1545, 1546, RTip{}, t16_1080()}, RNode{1565, 1567, RTip{}, t16_1081()}}, RNode{2096, 2110, RNode{1792, 1805, RTip{}, t16_1082()}, RNode{2142, 2142, RTip{}, t16_1083()}}}, RNode{3572, 3572, RNode{2800, 2800, RNode{2557, 2557, RTip{}, t16_1084()}, RNode{3191, 3191, RTip{}, t16_1085()}}, RNode{3844, 3858, RNode{3663, 3663, RTip{}, t16_1086()}, RNode{3898, 3901, t16_1087(), t16_1088()}}}}

def t16_1090() -> RT:
  RNode{4170, 4175, RTip{}, RTip{}}

def t16_1091() -> RT:
  RNode{5120, 5120, RTip{}, RTip{}}

def t16_1092() -> RT:
  RNode{5867, 5869, RTip{}, RTip{}}

def t16_1093() -> RT:
  RNode{6104, 6106, RTip{}, RTip{}}

def t16_1094() -> RT:
  RNode{6686, 6687, RTip{}, RTip{}}

def t16_1095() -> RT:
  RNode{6990, 6991, RTip{}, RTip{}}

def t16_1096() -> RT:
  RNode{7164, 7167, RTip{}, RTip{}}

def t16_1097() -> RT:
  RNode{7294, 7295, RTip{}, RTip{}}

def t16_1098() -> RT:
  RNode{7379, 7379, RTip{}, RTip{}}

def t16_1089() -> RT:
  RNode{6144, 6154, RNode{5742, 5742, RNode{4347, 4347, RNode{4057, 4058, RTip{}, t16_1090()}, RNode{4960, 4968, RTip{}, t16_1091()}}, RNode{5941, 5942, RNode{5787, 5788, RTip{}, t16_1092()}, RNode{6100, 6102, RTip{}, t16_1093()}}}, RNode{7002, 7008, RNode{6816, 6822, RNode{6468, 6469, RTip{}, t16_1094()}, RNode{6824, 6829, RTip{}, t16_1095()}}, RNode{7227, 7231, RNode{7037, 7039, RTip{}, t16_1096()}, RNode{7360, 7367, t16_1097(), t16_1098()}}}}

def t16_1100() -> RT:
  RNode{8261, 8273, RTip{}, RTip{}}

def t16_1101() -> RT:
  RNode{8333, 8334, RTip{}, RTip{}}

def t16_1102() -> RT:
  RNode{10088, 10101, RTip{}, RTip{}}

def t16_1103() -> RT:
  RNode{10627, 10648, RTip{}, RTip{}}

def t16_1104() -> RT:
  RNode{11513, 11516, RTip{}, RTip{}}

def t16_1105() -> RT:
  RNode{11776, 11822, RTip{}, RTip{}}

def t16_1106() -> RT:
  RNode{12289, 12291, RTip{}, RTip{}}

def t16_1107() -> RT:
  RNode{12308, 12319, RTip{}, RTip{}}

def t16_1108() -> RT:
  RNode{12349, 12349, RTip{}, RTip{}}

def t16_1099() -> RT:
  RNode{10712, 10715, RNode{8968, 8971, RNode{8275, 8286, RNode{8240, 8259, RTip{}, t16_1100()}, RNode{8317, 8318, RTip{}, t16_1101()}}, RNode{10181, 10182, RNode{9001, 9002, RTip{}, t16_1102()}, RNode{10214, 10223, RTip{}, t16_1103()}}}, RNode{11824, 11855, RNode{11518, 11519, RNode{10748, 10749, RTip{}, t16_1104()}, RNode{11632, 11632, RTip{}, t16_1105()}}, RNode{12296, 12305, RNode{11858, 11869, RTip{}, t16_1106()}, RNode{12336, 12336, t16_1107(), t16_1108()}}}}

def t16_1110() -> RT:
  RNode{42238, 42239, RTip{}, RTip{}}

def t16_1111() -> RT:
  RNode{42622, 42622, RTip{}, RTip{}}

def t16_1112() -> RT:
  RNode{43214, 43215, RTip{}, RTip{}}

def t16_1113() -> RT:
  RNode{43310, 43311, RTip{}, RTip{}}

def t16_1114() -> RT:
  RNode{43486, 43487, RTip{}, RTip{}}

def t16_1115() -> RT:
  RNode{43760, 43761, RTip{}, RTip{}}

def t16_1116() -> RT:
  RNode{65040, 65049, RTip{}, RTip{}}

def t16_1117() -> RT:
  RNode{65108, 65121, RTip{}, RTip{}}

def t16_1118() -> RT:
  RNode{65128, 65128, RTip{}, RTip{}}

def t16_1109() -> RT:
  RNode{43359, 43359, RNode{42738, 42743, RNode{42509, 42511, RNode{12539, 12539, RTip{}, t16_1110()}, RNode{42611, 42611, RTip{}, t16_1111()}}, RNode{43256, 43258, RNode{43124, 43127, RTip{}, t16_1112()}, RNode{43260, 43260, RTip{}, t16_1113()}}}, RNode{44011, 44011, RNode{43612, 43615, RNode{43457, 43469, RTip{}, t16_1114()}, RNode{43742, 43743, RTip{}, t16_1115()}}, RNode{65072, 65106, RNode{64830, 64831, RTip{}, t16_1116()}, RNode{65123, 65123, t16_1117(), t16_1118()}}}}

def t16_1120() -> RT:
  RNode{65285, 65290, RTip{}, RTip{}}

def t16_1121() -> RT:
  RNode{65311, 65312, RTip{}, RTip{}}

def t16_1122() -> RT:
  RNode{65371, 65371, RTip{}, RTip{}}

def t16_1123() -> RT:
  RNode{65792, 65794, RTip{}, RTip{}}

def t16_1124() -> RT:
  RNode{66927, 66927, RTip{}, RTip{}}

def t16_1125() -> RT:
  RNode{67903, 67903, RTip{}, RTip{}}

def t16_1126() -> RT:
  RNode{68336, 68342, RTip{}, RTip{}}

def t16_1127() -> RT:
  RNode{68505, 68508, RTip{}, RTip{}}

def t16_1128() -> RT:
  RNode{69293, 69293, RTip{}, RTip{}}

def t16_1119() -> RT:
  RNode{66463, 66463, RNode{65339, 65341, RNode{65292, 65295, RNode{65281, 65283, RTip{}, t16_1120()}, RNode{65306, 65307, RTip{}, t16_1121()}}, RNode{65373, 65373, RNode{65343, 65343, RTip{}, t16_1122()}, RNode{65375, 65381, RTip{}, t16_1123()}}}, RNode{68176, 68184, RNode{67671, 67671, RNode{66512, 66512, RTip{}, t16_1124()}, RNode{67871, 67871, RTip{}, t16_1125()}}, RNode{68409, 68415, RNode{68223, 68223, RTip{}, t16_1126()}, RNode{68974, 68974, t16_1127(), t16_1128()}}}}

def t16_1130() -> RT:
  RNode{69703, 69709, RTip{}, RTip{}}

def t16_1131() -> RT:
  RNode{69952, 69955, RTip{}, RTip{}}

def t16_1132() -> RT:
  RNode{70093, 70093, RTip{}, RTip{}}

def t16_1133() -> RT:
  RNode{70200, 70205, RTip{}, RTip{}}

def t16_1134() -> RT:
  RNode{70615, 70616, RTip{}, RTip{}}

def t16_1135() -> RT:
  RNode{70749, 70749, RTip{}, RTip{}}

def t16_1136() -> RT:
  RNode{71233, 71235, RTip{}, RTip{}}

def t16_1137() -> RT:
  RNode{71353, 71353, RTip{}, RTip{}}

def t16_1138() -> RT:
  RNode{71739, 71739, RTip{}, RTip{}}

def t16_1129() -> RT:
  RNode{70313, 70313, RNode{70004, 70005, RNode{69819, 69820, RNode{69510, 69513, RTip{}, t16_1130()}, RNode{69822, 69825, RTip{}, t16_1131()}}, RNode{70107, 70107, RNode{70085, 70088, RTip{}, t16_1132()}, RNode{70109, 70111, RTip{}, t16_1133()}}}, RNode{70854, 70854, RNode{70731, 70735, RNode{70612, 70613, RTip{}, t16_1134()}, RNode{70746, 70747, RTip{}, t16_1135()}}, RNode{71264, 71276, RNode{71105, 71127, RTip{}, t16_1136()}, RNode{71484, 71486, t16_1137(), t16_1138()}}}}

def t16_1140() -> RT:
  RNode{72255, 72262, RTip{}, RTip{}}

def t16_1141() -> RT:
  RNode{72448, 72457, RTip{}, RTip{}}

def t16_1142() -> RT:
  RNode{72816, 72817, RTip{}, RTip{}}

def t16_1143() -> RT:
  RNode{73727, 73727, RTip{}, RTip{}}

def t16_1144() -> RT:
  RNode{92782, 92783, RTip{}, RTip{}}

def t16_1145() -> RT:
  RNode{92996, 92996, RTip{}, RTip{}}

def t16_1146() -> RT:
  RNode{94178, 94178, RTip{}, RTip{}}

def t16_1147() -> RT:
  RNode{121479, 121483, RTip{}, RTip{}}

def t16_1148() -> RT:
  RNode{125278, 125279, RTip{}, RTip{}}

def t16_1139() -> RT:
  RNode{74864, 74868, RNode{72673, 72673, RNode{72346, 72348, RNode{72162, 72162, RTip{}, t16_1140()}, RNode{72350, 72354, RTip{}, t16_1141()}}, RNode{73463, 73464, RNode{72769, 72773, RTip{}, t16_1142()}, RNode{73539, 73551, RTip{}, t16_1143()}}}, RNode{93549, 93551, RNode{92917, 92917, RNode{77809, 77810, RTip{}, t16_1144()}, RNode{92983, 92987, RTip{}, t16_1145()}}, RNode{113823, 113823, RNode{93847, 93850, RTip{}, t16_1146()}, RNode{124415, 124415, t16_1147(), t16_1148()}}}}

def t16() -> RT:
  RNode{12448, 12448, RNode{4048, 4052, RNode{1523, 1524, t16_1070(), t16_1079()}, RNode{8208, 8231, t16_1089(), t16_1099()}}, RNode{69461, 69465, RNode{65130, 65131, t16_1109(), t16_1119()}, RNode{72004, 72006, t16_1129(), t16_1139()}}}

def up_16(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t16(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t16(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t16(), True{}, RTip{}, RTip{}}

# \p{Pc}: 6 ranges
def t17() -> RT:
  RNode{8276, 8276, RNode{95, 95, RTip{}, RNode{8255, 8256, RTip{}, RTip{}}}, RNode{65101, 65103, RNode{65075, 65076, RTip{}, RTip{}}, RNode{65343, 65343, RTip{}, RTip{}}}}

def up_17(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t17(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t17(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t17(), True{}, RTip{}, RTip{}}

# \p{Pd}: 20 ranges
def t18_1149() -> RT:
  RNode{45, 45, RTip{}, RTip{}}

def t18_1150() -> RT:
  RNode{1470, 1470, RTip{}, RNode{5120, 5120, RTip{}, RTip{}}}

def t18_1151() -> RT:
  RNode{8208, 8213, RTip{}, RTip{}}

def t18_1152() -> RT:
  RNode{11802, 11802, RTip{}, RNode{11834, 11835, RTip{}, RTip{}}}

def t18_1153() -> RT:
  RNode{11869, 11869, RTip{}, RTip{}}

def t18_1154() -> RT:
  RNode{12336, 12336, RTip{}, RNode{12448, 12448, RTip{}, RTip{}}}

def t18_1155() -> RT:
  RNode{65112, 65112, RTip{}, RNode{65123, 65123, RTip{}, RTip{}}}

def t18_1156() -> RT:
  RNode{68974, 68974, RTip{}, RNode{69293, 69293, RTip{}, RTip{}}}

def t18() -> RT:
  RNode{11840, 11840, RNode{6150, 6150, RNode{1418, 1418, t18_1149(), t18_1150()}, RNode{11799, 11799, t18_1151(), t18_1152()}}, RNode{65073, 65074, RNode{12316, 12316, t18_1153(), t18_1154()}, RNode{65293, 65293, t18_1155(), t18_1156()}}}

def up_18(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t18(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t18(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t18(), True{}, RTip{}, RTip{}}

# \p{Ps}: 79 ranges
def t19_1157() -> RT:
  RNode{3900, 3900, RNode{91, 91, RNode{40, 40, RTip{}, RTip{}}, RNode{123, 123, RTip{}, RNode{3898, 3898, RTip{}, RTip{}}}}, RNode{8218, 8218, RNode{5787, 5787, RTip{}, RTip{}}, RNode{8222, 8222, RTip{}, RNode{8261, 8261, RTip{}, RTip{}}}}}

def t19_1158() -> RT:
  RNode{10088, 10088, RNode{8968, 8968, RNode{8333, 8333, RTip{}, RTip{}}, RNode{8970, 8970, RTip{}, RNode{9001, 9001, RTip{}, RTip{}}}}, RNode{10092, 10092, RNode{10090, 10090, RTip{}, RTip{}}, RNode{10094, 10094, RTip{}, RNode{10096, 10096, RTip{}, RTip{}}}}}

def t19_1159() -> RT:
  RNode{10218, 10218, RNode{10181, 10181, RNode{10100, 10100, RTip{}, RTip{}}, RNode{10214, 10214, RTip{}, RNode{10216, 10216, RTip{}, RTip{}}}}, RNode{10222, 10222, RNode{10220, 10220, RTip{}, RTip{}}, RNode{10627, 10627, RTip{}, RNode{10629, 10629, RTip{}, RTip{}}}}}

def t19_1160() -> RT:
  RNode{10641, 10641, RNode{10635, 10635, RNode{10633, 10633, RTip{}, RTip{}}, RNode{10637, 10637, RTip{}, RNode{10639, 10639, RTip{}, RTip{}}}}, RNode{10645, 10645, RNode{10643, 10643, RTip{}, RTip{}}, RNode{10647, 10647, RTip{}, RNode{10712, 10712, RTip{}, RTip{}}}}}

def t19_1161() -> RT:
  RNode{11816, 11816, RNode{11810, 11810, RNode{10748, 10748, RTip{}, RTip{}}, RNode{11812, 11812, RTip{}, RNode{11814, 11814, RTip{}, RTip{}}}}, RNode{11861, 11861, RNode{11842, 11842, RTip{}, RTip{}}, RNode{11863, 11863, RTip{}, RNode{11865, 11865, RTip{}, RTip{}}}}}

def t19_1162() -> RT:
  RNode{12304, 12304, RNode{12298, 12298, RNode{12296, 12296, RTip{}, RTip{}}, RNode{12300, 12300, RTip{}, RNode{12302, 12302, RTip{}, RTip{}}}}, RNode{12310, 12310, RNode{12308, 12308, RTip{}, RTip{}}, RNode{12312, 12312, RTip{}, RNode{12314, 12314, RTip{}, RTip{}}}}}

def t19_1163() -> RT:
  RNode{65081, 65081, RNode{65047, 65047, RNode{64831, 64831, RTip{}, RTip{}}, RNode{65077, 65077, RTip{}, RNode{65079, 65079, RTip{}, RTip{}}}}, RNode{65085, 65085, RNode{65083, 65083, RTip{}, RTip{}}, RNode{65087, 65087, RTip{}, RNode{65089, 65089, RTip{}, RTip{}}}}}

def t19_1164() -> RT:
  RNode{65288, 65288, RNode{65113, 65113, RNode{65095, 65095, RTip{}, RTip{}}, RNode{65115, 65115, RTip{}, RNode{65117, 65117, RTip{}, RTip{}}}}, RNode{65371, 65371, RNode{65339, 65339, RTip{}, RTip{}}, RNode{65375, 65375, RTip{}, RNode{65378, 65378, RTip{}, RTip{}}}}}

def t19() -> RT:
  RNode{10714, 10714, RNode{10098, 10098, RNode{8317, 8317, t19_1157(), t19_1158()}, RNode{10631, 10631, t19_1159(), t19_1160()}}, RNode{12317, 12317, RNode{11867, 11867, t19_1161(), t19_1162()}, RNode{65091, 65091, t19_1163(), t19_1164()}}}

def up_19(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t19(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t19(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t19(), True{}, RTip{}, RTip{}}

# \p{Pe}: 76 ranges
def t20_1165() -> RT:
  RNode{3899, 3899, RNode{93, 93, RNode{41, 41, RTip{}, RTip{}}, RNode{125, 125, RTip{}, RTip{}}}, RNode{5788, 5788, RNode{3901, 3901, RTip{}, RTip{}}, RNode{8262, 8262, RTip{}, RNode{8318, 8318, RTip{}, RTip{}}}}}

def t20_1166() -> RT:
  RNode{10091, 10091, RNode{8971, 8971, RNode{8969, 8969, RTip{}, RTip{}}, RNode{9002, 9002, RTip{}, RNode{10089, 10089, RTip{}, RTip{}}}}, RNode{10095, 10095, RNode{10093, 10093, RTip{}, RTip{}}, RNode{10097, 10097, RTip{}, RNode{10099, 10099, RTip{}, RTip{}}}}}

def t20_1167() -> RT:
  RNode{10219, 10219, RNode{10215, 10215, RNode{10182, 10182, RTip{}, RTip{}}, RNode{10217, 10217, RTip{}, RTip{}}}, RNode{10223, 10223, RNode{10221, 10221, RTip{}, RTip{}}, RNode{10628, 10628, RTip{}, RNode{10630, 10630, RTip{}, RTip{}}}}}

def t20_1168() -> RT:
  RNode{10642, 10642, RNode{10636, 10636, RNode{10634, 10634, RTip{}, RTip{}}, RNode{10638, 10638, RTip{}, RNode{10640, 10640, RTip{}, RTip{}}}}, RNode{10646, 10646, RNode{10644, 10644, RTip{}, RTip{}}, RNode{10648, 10648, RTip{}, RNode{10713, 10713, RTip{}, RTip{}}}}}

def t20_1169() -> RT:
  RNode{11815, 11815, RNode{11811, 11811, RNode{10749, 10749, RTip{}, RTip{}}, RNode{11813, 11813, RTip{}, RTip{}}}, RNode{11862, 11862, RNode{11817, 11817, RTip{}, RTip{}}, RNode{11864, 11864, RTip{}, RNode{11866, 11866, RTip{}, RTip{}}}}}

def t20_1170() -> RT:
  RNode{12305, 12305, RNode{12299, 12299, RNode{12297, 12297, RTip{}, RTip{}}, RNode{12301, 12301, RTip{}, RNode{12303, 12303, RTip{}, RTip{}}}}, RNode{12311, 12311, RNode{12309, 12309, RTip{}, RTip{}}, RNode{12313, 12313, RTip{}, RNode{12315, 12315, RTip{}, RTip{}}}}}

def t20_1171() -> RT:
  RNode{65082, 65082, RNode{65048, 65048, RNode{64830, 64830, RTip{}, RTip{}}, RNode{65078, 65078, RTip{}, RNode{65080, 65080, RTip{}, RTip{}}}}, RNode{65086, 65086, RNode{65084, 65084, RTip{}, RTip{}}, RNode{65088, 65088, RTip{}, RNode{65090, 65090, RTip{}, RTip{}}}}}

def t20_1172() -> RT:
  RNode{65289, 65289, RNode{65114, 65114, RNode{65096, 65096, RTip{}, RTip{}}, RNode{65116, 65116, RTip{}, RNode{65118, 65118, RTip{}, RTip{}}}}, RNode{65373, 65373, RNode{65341, 65341, RTip{}, RTip{}}, RNode{65376, 65376, RTip{}, RNode{65379, 65379, RTip{}, RTip{}}}}}

def t20() -> RT:
  RNode{10715, 10715, RNode{10101, 10101, RNode{8334, 8334, t20_1165(), t20_1166()}, RNode{10632, 10632, t20_1167(), t20_1168()}}, RNode{12318, 12319, RNode{11868, 11868, t20_1169(), t20_1170()}, RNode{65092, 65092, t20_1171(), t20_1172()}}}

def up_20(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t20(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t20(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t20(), True{}, RTip{}, RTip{}}

# \p{Pi}: 11 ranges
def t21_1173() -> RT:
  RNode{8216, 8216, RTip{}, RTip{}}

def t21_1174() -> RT:
  RNode{8249, 8249, RTip{}, RTip{}}

def t21_1175() -> RT:
  RNode{11785, 11785, RTip{}, RTip{}}

def t21_1176() -> RT:
  RNode{11808, 11808, RTip{}, RTip{}}

def t21() -> RT:
  RNode{11778, 11778, RNode{8219, 8220, RNode{171, 171, RTip{}, t21_1173()}, RNode{8223, 8223, RTip{}, t21_1174()}}, RNode{11788, 11788, RNode{11780, 11780, RTip{}, t21_1175()}, RNode{11804, 11804, RTip{}, t21_1176()}}}

def up_21(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t21(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t21(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t21(), True{}, RTip{}, RTip{}}

# \p{Pf}: 10 ranges
def t22_1177() -> RT:
  RNode{8250, 8250, RTip{}, RTip{}}

def t22_1178() -> RT:
  RNode{11786, 11786, RTip{}, RTip{}}

def t22_1179() -> RT:
  RNode{11809, 11809, RTip{}, RTip{}}

def t22() -> RT:
  RNode{11779, 11779, RNode{8217, 8217, RNode{187, 187, RTip{}, RTip{}}, RNode{8221, 8221, RTip{}, t22_1177()}}, RNode{11789, 11789, RNode{11781, 11781, RTip{}, t22_1178()}, RNode{11805, 11805, RTip{}, t22_1179()}}}

def up_22(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t22(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t22(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t22(), True{}, RTip{}, RTip{}}

# \p{Po}: 193 ranges
def t23_1181() -> RT:
  RNode{37, 39, RTip{}, RTip{}}

def t23_1182() -> RT:
  RNode{46, 47, RTip{}, RTip{}}

def t23_1183() -> RT:
  RNode{92, 92, RTip{}, RTip{}}

def t23_1184() -> RT:
  RNode{182, 183, RTip{}, RTip{}}

def t23_1185() -> RT:
  RNode{903, 903, RTip{}, RTip{}}

def t23_1186() -> RT:
  RNode{1472, 1472, RTip{}, RTip{}}

def t23_1187() -> RT:
  RNode{1523, 1524, RTip{}, RTip{}}

def t23_1188() -> RT:
  RNode{1563, 1563, RTip{}, RTip{}}

def t23_1180() -> RT:
  RNode{191, 191, RNode{58, 59, RNode{42, 42, RNode{33, 35, RTip{}, t23_1181()}, RNode{44, 44, RTip{}, t23_1182()}}, RNode{161, 161, RNode{63, 64, RTip{}, t23_1183()}, RNode{167, 167, RTip{}, t23_1184()}}}, RNode{1475, 1475, RNode{1370, 1375, RNode{894, 894, RTip{}, t23_1185()}, RNode{1417, 1417, RTip{}, t23_1186()}}, RNode{1545, 1546, RNode{1478, 1478, RTip{}, t23_1187()}, RNode{1548, 1549, RTip{}, t23_1188()}}}}

def t23_1190() -> RT:
  RNode{1748, 1748, RTip{}, RTip{}}

def t23_1191() -> RT:
  RNode{2096, 2110, RTip{}, RTip{}}

def t23_1192() -> RT:
  RNode{2416, 2416, RTip{}, RTip{}}

def t23_1193() -> RT:
  RNode{2800, 2800, RTip{}, RTip{}}

def t23_1194() -> RT:
  RNode{3572, 3572, RTip{}, RTip{}}

def t23_1195() -> RT:
  RNode{3844, 3858, RTip{}, RTip{}}

def t23_1196() -> RT:
  RNode{4048, 4052, RTip{}, RTip{}}

def t23_1197() -> RT:
  RNode{4347, 4347, RTip{}, RTip{}}

def t23_1189() -> RT:
  RNode{3191, 3191, RNode{2142, 2142, RNode{1792, 1805, RNode{1642, 1645, RTip{}, t23_1190()}, RNode{2039, 2041, RTip{}, t23_1191()}}, RNode{2557, 2557, RNode{2404, 2405, RTip{}, t23_1192()}, RNode{2678, 2678, RTip{}, t23_1193()}}}, RNode{3860, 3860, RNode{3663, 3663, RNode{3204, 3204, RTip{}, t23_1194()}, RNode{3674, 3675, RTip{}, t23_1195()}}, RNode{4057, 4058, RNode{3973, 3973, RTip{}, t23_1196()}, RNode{4170, 4175, RTip{}, t23_1197()}}}}

def t23_1199() -> RT:
  RNode{5867, 5869, RTip{}, RTip{}}

def t23_1200() -> RT:
  RNode{6104, 6106, RTip{}, RTip{}}

def t23_1201() -> RT:
  RNode{6468, 6469, RTip{}, RTip{}}

def t23_1202() -> RT:
  RNode{6824, 6829, RTip{}, RTip{}}

def t23_1203() -> RT:
  RNode{7037, 7039, RTip{}, RTip{}}

def t23_1204() -> RT:
  RNode{7294, 7295, RTip{}, RTip{}}

def t23_1205() -> RT:
  RNode{8214, 8215, RTip{}, RTip{}}

def t23_1206() -> RT:
  RNode{8251, 8254, RTip{}, RTip{}}

def t23_1198() -> RT:
  RNode{6990, 6991, RNode{6144, 6149, RNode{5941, 5942, RNode{5742, 5742, RTip{}, t23_1199()}, RNode{6100, 6102, RTip{}, t23_1200()}}, RNode{6686, 6687, RNode{6151, 6154, RTip{}, t23_1201()}, RNode{6816, 6822, RTip{}, t23_1202()}}}, RNode{7360, 7367, RNode{7164, 7167, RNode{7002, 7008, RTip{}, t23_1203()}, RNode{7227, 7231, RTip{}, t23_1204()}}, RNode{8224, 8231, RNode{7379, 7379, RTip{}, t23_1205()}, RNode{8240, 8248, RTip{}, t23_1206()}}}}

def t23_1208() -> RT:
  RNode{8275, 8275, RTip{}, RTip{}}

def t23_1209() -> RT:
  RNode{11518, 11519, RTip{}, RTip{}}

def t23_1210() -> RT:
  RNode{11782, 11784, RTip{}, RTip{}}

def t23_1211() -> RT:
  RNode{11800, 11801, RTip{}, RTip{}}

def t23_1212() -> RT:
  RNode{11818, 11822, RTip{}, RTip{}}

def t23_1213() -> RT:
  RNode{11841, 11841, RTip{}, RTip{}}

def t23_1214() -> RT:
  RNode{12289, 12291, RTip{}, RTip{}}

def t23_1215() -> RT:
  RNode{12539, 12539, RTip{}, RTip{}}

def t23_1216() -> RT:
  RNode{42509, 42511, RTip{}, RTip{}}

def t23_1207() -> RT:
  RNode{11803, 11803, RNode{11632, 11632, RNode{8277, 8286, RNode{8263, 8273, RTip{}, t23_1208()}, RNode{11513, 11516, RTip{}, t23_1209()}}, RNode{11787, 11787, RNode{11776, 11777, RTip{}, t23_1210()}, RNode{11790, 11798, RTip{}, t23_1211()}}}, RNode{11843, 11855, RNode{11824, 11833, RNode{11806, 11807, RTip{}, t23_1212()}, RNode{11836, 11839, RTip{}, t23_1213()}}, RNode{12349, 12349, RNode{11858, 11860, RTip{}, t23_1214()}, RNode{42238, 42239, t23_1215(), t23_1216()}}}}

def t23_1218() -> RT:
  RNode{42738, 42743, RTip{}, RTip{}}

def t23_1219() -> RT:
  RNode{43256, 43258, RTip{}, RTip{}}

def t23_1220() -> RT:
  RNode{43359, 43359, RTip{}, RTip{}}

def t23_1221() -> RT:
  RNode{43612, 43615, RTip{}, RTip{}}

def t23_1222() -> RT:
  RNode{44011, 44011, RTip{}, RTip{}}

def t23_1223() -> RT:
  RNode{65072, 65072, RTip{}, RTip{}}

def t23_1224() -> RT:
  RNode{65104, 65106, RTip{}, RTip{}}

def t23_1225() -> RT:
  RNode{65128, 65128, RTip{}, RTip{}}

def t23_1217() -> RT:
  RNode{43742, 43743, RNode{43260, 43260, RNode{43124, 43127, RNode{42622, 42622, RTip{}, t23_1218()}, RNode{43214, 43215, RTip{}, t23_1219()}}, RNode{43457, 43469, RNode{43310, 43311, RTip{}, t23_1220()}, RNode{43486, 43487, RTip{}, t23_1221()}}}, RNode{65093, 65094, RNode{65040, 65046, RNode{43760, 43761, RTip{}, t23_1222()}, RNode{65049, 65049, RTip{}, t23_1223()}}, RNode{65108, 65111, RNode{65097, 65100, RTip{}, t23_1224()}, RNode{65119, 65121, RTip{}, t23_1225()}}}}

def t23_1227() -> RT:
  RNode{65285, 65287, RTip{}, RTip{}}

def t23_1228() -> RT:
  RNode{65294, 65295, RTip{}, RTip{}}

def t23_1229() -> RT:
  RNode{65340, 65340, RTip{}, RTip{}}

def t23_1230() -> RT:
  RNode{65792, 65794, RTip{}, RTip{}}

def t23_1231() -> RT:
  RNode{66927, 66927, RTip{}, RTip{}}

def t23_1232() -> RT:
  RNode{67903, 67903, RTip{}, RTip{}}

def t23_1233() -> RT:
  RNode{68336, 68342, RTip{}, RTip{}}

def t23_1234() -> RT:
  RNode{69461, 69465, RTip{}, RTip{}}

def t23_1226() -> RT:
  RNode{66463, 66463, RNode{65306, 65307, RNode{65290, 65290, RNode{65281, 65283, RTip{}, t23_1227()}, RNode{65292, 65292, RTip{}, t23_1228()}}, RNode{65377, 65377, RNode{65311, 65312, RTip{}, t23_1229()}, RNode{65380, 65381, RTip{}, t23_1230()}}}, RNode{68176, 68184, RNode{67671, 67671, RNode{66512, 66512, RTip{}, t23_1231()}, RNode{67871, 67871, RTip{}, t23_1232()}}, RNode{68409, 68415, RNode{68223, 68223, RTip{}, t23_1233()}, RNode{68505, 68508, RTip{}, t23_1234()}}}}

def t23_1236() -> RT:
  RNode{69819, 69820, RTip{}, RTip{}}

def t23_1237() -> RT:
  RNode{70004, 70005, RTip{}, RTip{}}

def t23_1238() -> RT:
  RNode{70107, 70107, RTip{}, RTip{}}

def t23_1239() -> RT:
  RNode{70313, 70313, RTip{}, RTip{}}

def t23_1240() -> RT:
  RNode{70731, 70735, RTip{}, RTip{}}

def t23_1241() -> RT:
  RNode{70854, 70854, RTip{}, RTip{}}

def t23_1242() -> RT:
  RNode{71264, 71276, RTip{}, RTip{}}

def t23_1243() -> RT:
  RNode{71739, 71739, RTip{}, RTip{}}

def t23_1235() -> RT:
  RNode{70612, 70613, RNode{70085, 70088, RNode{69822, 69825, RNode{69703, 69709, RTip{}, t23_1236()}, RNode{69952, 69955, RTip{}, t23_1237()}}, RNode{70109, 70111, RNode{70093, 70093, RTip{}, t23_1238()}, RNode{70200, 70205, RTip{}, t23_1239()}}}, RNode{71105, 71127, RNode{70746, 70747, RNode{70615, 70616, RTip{}, t23_1240()}, RNode{70749, 70749, RTip{}, t23_1241()}}, RNode{71353, 71353, RNode{71233, 71235, RTip{}, t23_1242()}, RNode{71484, 71486, RTip{}, t23_1243()}}}}

def t23_1245() -> RT:
  RNode{72255, 72262, RTip{}, RTip{}}

def t23_1246() -> RT:
  RNode{72448, 72457, RTip{}, RTip{}}

def t23_1247() -> RT:
  RNode{72816, 72817, RTip{}, RTip{}}

def t23_1248() -> RT:
  RNode{73727, 73727, RTip{}, RTip{}}

def t23_1249() -> RT:
  RNode{92782, 92783, RTip{}, RTip{}}

def t23_1250() -> RT:
  RNode{92996, 92996, RTip{}, RTip{}}

def t23_1251() -> RT:
  RNode{94178, 94178, RTip{}, RTip{}}

def t23_1252() -> RT:
  RNode{121479, 121483, RTip{}, RTip{}}

def t23_1253() -> RT:
  RNode{125278, 125279, RTip{}, RTip{}}

def t23_1244() -> RT:
  RNode{74864, 74868, RNode{72673, 72673, RNode{72346, 72348, RNode{72162, 72162, RTip{}, t23_1245()}, RNode{72350, 72354, RTip{}, t23_1246()}}, RNode{73463, 73464, RNode{72769, 72773, RTip{}, t23_1247()}, RNode{73539, 73551, RTip{}, t23_1248()}}}, RNode{93549, 93551, RNode{92917, 92917, RNode{77809, 77810, RTip{}, t23_1249()}, RNode{92983, 92987, RTip{}, t23_1250()}}, RNode{113823, 113823, RNode{93847, 93850, RTip{}, t23_1251()}, RNode{124415, 124415, t23_1252(), t23_1253()}}}}

def t23() -> RT:
  RNode{42611, 42611, RNode{4960, 4968, RNode{1565, 1567, t23_1180(), t23_1189()}, RNode{8257, 8259, t23_1198(), t23_1207()}}, RNode{69510, 69513, RNode{65130, 65131, t23_1217(), t23_1226()}, RNode{72004, 72006, t23_1235(), t23_1244()}}}

def up_23(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t23(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t23(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t23(), True{}, RTip{}, RTip{}}

# \p{S}: 236 ranges
def t24_1255() -> RT:
  RNode{43, 43, RTip{}, RTip{}}

def t24_1256() -> RT:
  RNode{94, 94, RTip{}, RTip{}}

def t24_1257() -> RT:
  RNode{124, 124, RTip{}, RTip{}}

def t24_1258() -> RT:
  RNode{168, 169, RTip{}, RTip{}}

def t24_1259() -> RT:
  RNode{174, 177, RTip{}, RTip{}}

def t24_1260() -> RT:
  RNode{184, 184, RTip{}, RTip{}}

def t24_1261() -> RT:
  RNode{706, 709, RTip{}, RTip{}}

def t24_1262() -> RT:
  RNode{741, 747, RTip{}, RTip{}}

def t24_1263() -> RT:
  RNode{751, 767, RTip{}, RTip{}}

def t24_1264() -> RT:
  RNode{900, 901, RTip{}, RTip{}}

def t24_1265() -> RT:
  RNode{1154, 1154, RTip{}, RTip{}}

def t24_1266() -> RT:
  RNode{1542, 1544, RTip{}, RTip{}}

def t24_1267() -> RT:
  RNode{1550, 1551, RTip{}, RTip{}}

def t24_1254() -> RT:
  RNode{215, 215, RNode{126, 126, RNode{60, 62, RNode{36, 36, RTip{}, t24_1255()}, RNode{96, 96, t24_1256(), t24_1257()}}, RNode{172, 172, RNode{162, 166, RTip{}, t24_1258()}, RNode{180, 180, t24_1259(), t24_1260()}}}, RNode{885, 885, RNode{722, 735, RNode{247, 247, RTip{}, t24_1261()}, RNode{749, 749, t24_1262(), t24_1263()}}, RNode{1421, 1423, RNode{1014, 1014, t24_1264(), t24_1265()}, RNode{1547, 1547, t24_1266(), t24_1267()}}}}

def t24_1269() -> RT:
  RNode{1789, 1790, RTip{}, RTip{}}

def t24_1270() -> RT:
  RNode{2046, 2047, RTip{}, RTip{}}

def t24_1271() -> RT:
  RNode{2546, 2547, RTip{}, RTip{}}

def t24_1272() -> RT:
  RNode{2801, 2801, RTip{}, RTip{}}

def t24_1273() -> RT:
  RNode{3059, 3066, RTip{}, RTip{}}

def t24_1274() -> RT:
  RNode{3407, 3407, RTip{}, RTip{}}

def t24_1275() -> RT:
  RNode{3647, 3647, RTip{}, RTip{}}

def t24_1276() -> RT:
  RNode{3861, 3863, RTip{}, RTip{}}

def t24_1277() -> RT:
  RNode{3892, 3892, RTip{}, RTip{}}

def t24_1278() -> RT:
  RNode{3896, 3896, RTip{}, RTip{}}

def t24_1279() -> RT:
  RNode{4039, 4044, RTip{}, RTip{}}

def t24_1280() -> RT:
  RNode{4053, 4056, RTip{}, RTip{}}

def t24_1281() -> RT:
  RNode{5008, 5017, RTip{}, RTip{}}

def t24_1282() -> RT:
  RNode{6107, 6107, RTip{}, RTip{}}

def t24_1268() -> RT:
  RNode{3841, 3843, RNode{2554, 2555, RNode{2038, 2038, RNode{1769, 1769, RTip{}, t24_1269()}, RNode{2184, 2184, t24_1270(), t24_1271()}}, RNode{3199, 3199, RNode{2928, 2928, t24_1272(), t24_1273()}, RNode{3449, 3449, t24_1274(), t24_1275()}}}, RNode{4030, 4037, RNode{3866, 3871, RNode{3859, 3859, RTip{}, t24_1276()}, RNode{3894, 3894, t24_1277(), t24_1278()}}, RNode{4254, 4255, RNode{4046, 4047, t24_1279(), t24_1280()}, RNode{5741, 5741, t24_1281(), t24_1282()}}}}

def t24_1284() -> RT:
  RNode{7009, 7018, RTip{}, RTip{}}

def t24_1285() -> RT:
  RNode{8125, 8125, RTip{}, RTip{}}

def t24_1286() -> RT:
  RNode{8141, 8143, RTip{}, RTip{}}

def t24_1287() -> RT:
  RNode{8189, 8190, RTip{}, RTip{}}

def t24_1288() -> RT:
  RNode{8274, 8274, RTip{}, RTip{}}

def t24_1289() -> RT:
  RNode{8330, 8332, RTip{}, RTip{}}

def t24_1290() -> RT:
  RNode{8451, 8454, RTip{}, RTip{}}

def t24_1291() -> RT:
  RNode{8468, 8468, RTip{}, RTip{}}

def t24_1292() -> RT:
  RNode{8478, 8483, RTip{}, RTip{}}

def t24_1293() -> RT:
  RNode{8487, 8487, RTip{}, RTip{}}

def t24_1294() -> RT:
  RNode{8494, 8494, RTip{}, RTip{}}

def t24_1295() -> RT:
  RNode{8512, 8516, RTip{}, RTip{}}

def t24_1296() -> RT:
  RNode{8527, 8527, RTip{}, RTip{}}

def t24_1283() -> RT:
  RNode{8352, 8384, RNode{8157, 8159, RNode{7028, 7036, RNode{6622, 6655, RTip{}, t24_1284()}, RNode{8127, 8129, t24_1285(), t24_1286()}}, RNode{8260, 8260, RNode{8173, 8175, RTip{}, t24_1287()}, RNode{8314, 8316, t24_1288(), t24_1289()}}}, RNode{8485, 8485, RNode{8456, 8457, RNode{8448, 8449, RTip{}, t24_1290()}, RNode{8470, 8472, t24_1291(), t24_1292()}}, RNode{8506, 8507, RNode{8489, 8489, t24_1293(), t24_1294()}, RNode{8522, 8525, t24_1295(), t24_1296()}}}}

def t24_1298() -> RT:
  RNode{8972, 9000, RTip{}, RTip{}}

def t24_1299() -> RT:
  RNode{9280, 9290, RTip{}, RTip{}}

def t24_1300() -> RT:
  RNode{9472, 10087, RTip{}, RTip{}}

def t24_1301() -> RT:
  RNode{10183, 10213, RTip{}, RTip{}}

def t24_1302() -> RT:
  RNode{10649, 10711, RTip{}, RTip{}}

def t24_1303() -> RT:
  RNode{10750, 11123, RTip{}, RTip{}}

def t24_1304() -> RT:
  RNode{11159, 11263, RTip{}, RTip{}}

def t24_1305() -> RT:
  RNode{11904, 11929, RTip{}, RTip{}}

def t24_1306() -> RT:
  RNode{12032, 12245, RTip{}, RTip{}}

def t24_1307() -> RT:
  RNode{12292, 12292, RTip{}, RTip{}}

def t24_1308() -> RT:
  RNode{12320, 12320, RTip{}, RTip{}}

def t24_1309() -> RT:
  RNode{12350, 12351, RTip{}, RTip{}}

def t24_1310() -> RT:
  RNode{12688, 12689, RTip{}, RTip{}}

def t24_1311() -> RT:
  RNode{12736, 12773, RTip{}, RTip{}}

def t24_1297() -> RT:
  RNode{11493, 11498, RNode{10132, 10180, RNode{9003, 9257, RNode{8592, 8967, RTip{}, t24_1298()}, RNode{9372, 9449, t24_1299(), t24_1300()}}, RNode{10716, 10747, RNode{10224, 10626, t24_1301(), t24_1302()}, RNode{11126, 11157, t24_1303(), t24_1304()}}}, RNode{12306, 12307, RNode{11931, 12019, RNode{11856, 11857, RTip{}, t24_1305()}, RNode{12272, 12287, t24_1306(), t24_1307()}}, RNode{12443, 12444, RNode{12342, 12343, t24_1308(), t24_1309()}, RNode{12694, 12703, t24_1310(), t24_1311()}}}}

def t24_1313() -> RT:
  RNode{12842, 12871, RTip{}, RTip{}}

def t24_1314() -> RT:
  RNode{12896, 12927, RTip{}, RTip{}}

def t24_1315() -> RT:
  RNode{12992, 13311, RTip{}, RTip{}}

def t24_1316() -> RT:
  RNode{42752, 42774, RTip{}, RTip{}}

def t24_1317() -> RT:
  RNode{42889, 42890, RTip{}, RTip{}}

def t24_1318() -> RT:
  RNode{43062, 43065, RTip{}, RTip{}}

def t24_1319() -> RT:
  RNode{43882, 43883, RTip{}, RTip{}}

def t24_1320() -> RT:
  RNode{64434, 64450, RTip{}, RTip{}}

def t24_1321() -> RT:
  RNode{64975, 64975, RTip{}, RTip{}}

def t24_1322() -> RT:
  RNode{65122, 65122, RTip{}, RTip{}}

def t24_1323() -> RT:
  RNode{65129, 65129, RTip{}, RTip{}}

def t24_1324() -> RT:
  RNode{65291, 65291, RTip{}, RTip{}}

def t24_1325() -> RT:
  RNode{65342, 65342, RTip{}, RTip{}}

def t24_1312() -> RT:
  RNode{43639, 43641, RNode{19904, 19967, RNode{12880, 12880, RNode{12800, 12830, RTip{}, t24_1313()}, RNode{12938, 12976, t24_1314(), t24_1315()}}, RNode{42784, 42785, RNode{42128, 42182, RTip{}, t24_1316()}, RNode{43048, 43051, t24_1317(), t24_1318()}}}, RNode{65020, 65023, RNode{64297, 64297, RNode{43867, 43867, RTip{}, t24_1319()}, RNode{64832, 64847, t24_1320(), t24_1321()}}, RNode{65284, 65284, RNode{65124, 65126, t24_1322(), t24_1323()}, RNode{65308, 65310, t24_1324(), t24_1325()}}}}

def t24_1327() -> RT:
  RNode{65374, 65374, RTip{}, RTip{}}

def t24_1328() -> RT:
  RNode{65512, 65518, RTip{}, RTip{}}

def t24_1329() -> RT:
  RNode{65847, 65855, RTip{}, RTip{}}

def t24_1330() -> RT:
  RNode{65932, 65934, RTip{}, RTip{}}

def t24_1331() -> RT:
  RNode{65952, 65952, RTip{}, RTip{}}

def t24_1332() -> RT:
  RNode{67703, 67704, RTip{}, RTip{}}

def t24_1333() -> RT:
  RNode{69006, 69007, RTip{}, RTip{}}

def t24_1334() -> RT:
  RNode{92988, 92991, RTip{}, RTip{}}

def t24_1335() -> RT:
  RNode{113820, 113820, RTip{}, RTip{}}

def t24_1336() -> RT:
  RNode{118016, 118451, RTip{}, RTip{}}

def t24_1337() -> RT:
  RNode{118784, 119029, RTip{}, RTip{}}

def t24_1338() -> RT:
  RNode{119081, 119140, RTip{}, RTip{}}

def t24_1339() -> RT:
  RNode{119171, 119172, RTip{}, RTip{}}

def t24_1340() -> RT:
  RNode{119214, 119274, RTip{}, RTip{}}

def t24_1326() -> RT:
  RNode{71487, 71487, RNode{65913, 65929, RNode{65504, 65510, RNode{65372, 65372, RTip{}, t24_1327()}, RNode{65532, 65533, t24_1328(), t24_1329()}}, RNode{66000, 66044, RNode{65936, 65948, t24_1330(), t24_1331()}, RNode{68296, 68296, t24_1332(), t24_1333()}}}, RNode{118608, 118723, RNode{92997, 92997, RNode{73685, 73713, RTip{}, t24_1334()}, RNode{117760, 117999, t24_1335(), t24_1336()}}, RNode{119146, 119148, RNode{119040, 119078, t24_1337(), t24_1338()}, RNode{119180, 119209, t24_1339(), t24_1340()}}}}

def t24_1342() -> RT:
  RNode{119552, 119638, RTip{}, RTip{}}

def t24_1343() -> RT:
  RNode{120539, 120539, RTip{}, RTip{}}

def t24_1344() -> RT:
  RNode{120597, 120597, RTip{}, RTip{}}

def t24_1345() -> RT:
  RNode{120655, 120655, RTip{}, RTip{}}

def t24_1346() -> RT:
  RNode{120713, 120713, RTip{}, RTip{}}

def t24_1347() -> RT:
  RNode{120771, 120771, RTip{}, RTip{}}

def t24_1348() -> RT:
  RNode{121399, 121402, RTip{}, RTip{}}

def t24_1349() -> RT:
  RNode{121477, 121478, RTip{}, RTip{}}

def t24_1350() -> RT:
  RNode{123647, 123647, RTip{}, RTip{}}

def t24_1351() -> RT:
  RNode{126128, 126128, RTip{}, RTip{}}

def t24_1352() -> RT:
  RNode{126704, 126705, RTip{}, RTip{}}

def t24_1353() -> RT:
  RNode{127024, 127123, RTip{}, RTip{}}

def t24_1354() -> RT:
  RNode{127153, 127167, RTip{}, RTip{}}

def t24_1355() -> RT:
  RNode{127185, 127221, RTip{}, RTip{}}

def t24_1341() -> RT:
  RNode{121453, 121460, RNode{120629, 120629, RNode{120513, 120513, RNode{119365, 119365, RTip{}, t24_1342()}, RNode{120571, 120571, t24_1343(), t24_1344()}}, RNode{120745, 120745, RNode{120687, 120687, t24_1345(), t24_1346()}, RNode{120832, 121343, t24_1347(), t24_1348()}}}, RNode{126254, 126254, RNode{123215, 123215, RNode{121462, 121475, RTip{}, t24_1349()}, RNode{126124, 126124, t24_1350(), t24_1351()}}, RNode{127136, 127150, RNode{126976, 127019, t24_1352(), t24_1353()}, RNode{127169, 127183, t24_1354(), t24_1355()}}}}

def t24_1357() -> RT:
  RNode{127504, 127547, RTip{}, RTip{}}

def t24_1358() -> RT:
  RNode{127568, 127569, RTip{}, RTip{}}

def t24_1359() -> RT:
  RNode{127744, 128727, RTip{}, RTip{}}

def t24_1360() -> RT:
  RNode{128752, 128764, RTip{}, RTip{}}

def t24_1361() -> RT:
  RNode{128891, 128985, RTip{}, RTip{}}

def t24_1362() -> RT:
  RNode{129008, 129008, RTip{}, RTip{}}

def t24_1363() -> RT:
  RNode{129040, 129095, RTip{}, RTip{}}

def t24_1364() -> RT:
  RNode{129168, 129197, RTip{}, RTip{}}

def t24_1365() -> RT:
  RNode{129216, 129217, RTip{}, RTip{}}

def t24_1366() -> RT:
  RNode{129632, 129645, RTip{}, RTip{}}

def t24_1367() -> RT:
  RNode{129664, 129673, RTip{}, RTip{}}

def t24_1368() -> RT:
  RNode{129742, 129756, RTip{}, RTip{}}

def t24_1369() -> RT:
  RNode{129776, 129784, RTip{}, RTip{}}

def t24_1370() -> RT:
  RNode{129940, 130031, RTip{}, RTip{}}

def t24_1356() -> RT:
  RNode{129104, 129113, RNode{128732, 128748, RNode{127552, 127560, RNode{127462, 127490, RTip{}, t24_1357()}, RNode{127584, 127589, t24_1358(), t24_1359()}}, RNode{128992, 129003, RNode{128768, 128886, t24_1360(), t24_1361()}, RNode{129024, 129035, t24_1362(), t24_1363()}}}, RNode{129648, 129660, RNode{129200, 129211, RNode{129120, 129159, RTip{}, t24_1364()}, RNode{129280, 129619, t24_1365(), t24_1366()}}, RNode{129759, 129769, RNode{129679, 129734, t24_1367(), t24_1368()}, RNode{129792, 129938, t24_1369(), t24_1370()}}}}

def t24() -> RT:
  RNode{12783, 12783, RNode{6464, 6464, RNode{1758, 1758, t24_1254(), t24_1268()}, RNode{8586, 8587, t24_1283(), t24_1297()}}, RNode{119296, 119361, RNode{65344, 65344, t24_1312(), t24_1326()}, RNode{127245, 127405, t24_1341(), t24_1356()}}}

def up_24(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t24(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t24(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t24(), True{}, RTip{}, RTip{}}

# \p{Sm}: 65 ranges
def t25_1371() -> RT:
  RNode{126, 126, RNode{60, 62, RNode{43, 43, RTip{}, RTip{}}, RNode{124, 124, RTip{}, RTip{}}}, RNode{177, 177, RNode{172, 172, RTip{}, RTip{}}, RNode{215, 215, RTip{}, RTip{}}}}

def t25_1372() -> RT:
  RNode{8274, 8274, RNode{1542, 1544, RNode{1014, 1014, RTip{}, RTip{}}, RNode{8260, 8260, RTip{}, RTip{}}}, RNode{8330, 8332, RNode{8314, 8316, RTip{}, RTip{}}, RNode{8472, 8472, RTip{}, RTip{}}}}

def t25_1373() -> RT:
  RNode{8608, 8608, RNode{8592, 8596, RNode{8523, 8523, RTip{}, RTip{}}, RNode{8602, 8603, RTip{}, RTip{}}}, RNode{8614, 8614, RNode{8611, 8611, RTip{}, RTip{}}, RNode{8622, 8622, RTip{}, RTip{}}}}

def t25_1374() -> RT:
  RNode{8992, 8993, RNode{8660, 8660, RNode{8658, 8658, RTip{}, RTip{}}, RNode{8692, 8959, RTip{}, RTip{}}}, RNode{9115, 9139, RNode{9084, 9084, RTip{}, RTip{}}, RNode{9180, 9185, RTip{}, RNode{9655, 9655, RTip{}, RTip{}}}}}

def t25_1375() -> RT:
  RNode{10183, 10213, RNode{9839, 9839, RNode{9720, 9727, RTip{}, RTip{}}, RNode{10176, 10180, RTip{}, RTip{}}}, RNode{10496, 10626, RNode{10224, 10239, RTip{}, RTip{}}, RNode{10649, 10711, RTip{}, RTip{}}}}

def t25_1376() -> RT:
  RNode{64297, 64297, RNode{11056, 11076, RNode{10750, 11007, RTip{}, RTip{}}, RNode{11079, 11084, RTip{}, RTip{}}}, RNode{65124, 65126, RNode{65122, 65122, RTip{}, RTip{}}, RNode{65291, 65291, RTip{}, RTip{}}}}

def t25_1377() -> RT:
  RNode{65513, 65516, RNode{65374, 65374, RNode{65372, 65372, RTip{}, RTip{}}, RNode{65506, 65506, RTip{}, RTip{}}}, RNode{120513, 120513, RNode{69006, 69007, RTip{}, RTip{}}, RNode{120539, 120539, RTip{}, RTip{}}}}

def t25_1378() -> RT:
  RNode{120687, 120687, RNode{120629, 120629, RNode{120597, 120597, RTip{}, RTip{}}, RNode{120655, 120655, RTip{}, RTip{}}}, RNode{120745, 120745, RNode{120713, 120713, RTip{}, RTip{}}, RNode{120771, 120771, RTip{}, RNode{126704, 126705, RTip{}, RTip{}}}}}

def t25() -> RT:
  RNode{9665, 9665, RNode{8512, 8516, RNode{247, 247, t25_1371(), t25_1372()}, RNode{8654, 8655, t25_1373(), t25_1374()}}, RNode{65308, 65310, RNode{10716, 10747, t25_1375(), t25_1376()}, RNode{120571, 120571, t25_1377(), t25_1378()}}}

def up_25(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t25(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t25(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t25(), True{}, RTip{}, RTip{}}

# \p{Sc}: 21 ranges
def t26_1379() -> RT:
  RNode{36, 36, RTip{}, RTip{}}

def t26_1380() -> RT:
  RNode{1423, 1423, RTip{}, RNode{1547, 1547, RTip{}, RTip{}}}

def t26_1381() -> RT:
  RNode{2546, 2547, RTip{}, RNode{2555, 2555, RTip{}, RTip{}}}

def t26_1382() -> RT:
  RNode{3065, 3065, RTip{}, RNode{3647, 3647, RTip{}, RTip{}}}

def t26_1383() -> RT:
  RNode{8352, 8384, RTip{}, RTip{}}

def t26_1384() -> RT:
  RNode{65020, 65020, RTip{}, RNode{65129, 65129, RTip{}, RTip{}}}

def t26_1385() -> RT:
  RNode{65504, 65505, RTip{}, RNode{65509, 65510, RTip{}, RTip{}}}

def t26_1386() -> RT:
  RNode{123647, 123647, RTip{}, RNode{126128, 126128, RTip{}, RTip{}}}

def t26() -> RT:
  RNode{6107, 6107, RNode{2046, 2047, RNode{162, 165, t26_1379(), t26_1380()}, RNode{2801, 2801, t26_1381(), t26_1382()}}, RNode{65284, 65284, RNode{43064, 43064, t26_1383(), t26_1384()}, RNode{73693, 73696, t26_1385(), t26_1386()}}}

def up_26(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t26(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t26(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t26(), True{}, RTip{}, RTip{}}

# \p{Sk}: 31 ranges
def t27_1387() -> RT:
  RNode{96, 96, RNode{94, 94, RTip{}, RTip{}}, RNode{168, 168, RTip{}, RTip{}}}

def t27_1388() -> RT:
  RNode{184, 184, RNode{180, 180, RTip{}, RTip{}}, RNode{706, 709, RTip{}, RTip{}}}

def t27_1389() -> RT:
  RNode{749, 749, RNode{741, 747, RTip{}, RTip{}}, RNode{751, 767, RTip{}, RTip{}}}

def t27_1390() -> RT:
  RNode{2184, 2184, RNode{900, 901, RTip{}, RTip{}}, RNode{8125, 8125, RTip{}, RTip{}}}

def t27_1391() -> RT:
  RNode{8157, 8159, RNode{8141, 8143, RTip{}, RTip{}}, RNode{8173, 8175, RTip{}, RTip{}}}

def t27_1392() -> RT:
  RNode{42752, 42774, RNode{12443, 12444, RTip{}, RTip{}}, RNode{42784, 42785, RTip{}, RTip{}}}

def t27_1393() -> RT:
  RNode{43882, 43883, RNode{43867, 43867, RTip{}, RTip{}}, RNode{64434, 64450, RTip{}, RTip{}}}

def t27_1394() -> RT:
  RNode{65507, 65507, RNode{65344, 65344, RTip{}, RTip{}}, RNode{127995, 127999, RTip{}, RTip{}}}

def t27() -> RT:
  RNode{8127, 8129, RNode{722, 735, RNode{175, 175, t27_1387(), t27_1388()}, RNode{885, 885, t27_1389(), t27_1390()}}, RNode{42889, 42890, RNode{8189, 8190, t27_1391(), t27_1392()}, RNode{65342, 65342, t27_1393(), t27_1394()}}}

def up_27(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t27(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t27(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t27(), True{}, RTip{}, RTip{}}

# \p{So}: 187 ranges
def t28_1396() -> RT:
  RNode{176, 176, RTip{}, RTip{}}

def t28_1397() -> RT:
  RNode{1550, 1551, RTip{}, RTip{}}

def t28_1398() -> RT:
  RNode{1789, 1790, RTip{}, RTip{}}

def t28_1399() -> RT:
  RNode{2928, 2928, RTip{}, RTip{}}

def t28_1400() -> RT:
  RNode{3199, 3199, RTip{}, RTip{}}

def t28_1401() -> RT:
  RNode{3841, 3843, RTip{}, RTip{}}

def t28_1402() -> RT:
  RNode{3866, 3871, RTip{}, RTip{}}

def t28_1395() -> RT:
  RNode{2038, 2038, RNode{1154, 1154, RNode{169, 169, RNode{166, 166, RTip{}, RTip{}}, RNode{174, 174, RTip{}, t28_1396()}}, RNode{1758, 1758, RNode{1421, 1422, RTip{}, t28_1397()}, RNode{1769, 1769, RTip{}, t28_1398()}}}, RNode{3407, 3407, RNode{3059, 3064, RNode{2554, 2554, RTip{}, t28_1399()}, RNode{3066, 3066, RTip{}, t28_1400()}}, RNode{3859, 3859, RNode{3449, 3449, RTip{}, t28_1401()}, RNode{3861, 3863, RTip{}, t28_1402()}}}}

def t28_1404() -> RT:
  RNode{3896, 3896, RTip{}, RTip{}}

def t28_1405() -> RT:
  RNode{4046, 4047, RTip{}, RTip{}}

def t28_1406() -> RT:
  RNode{5008, 5017, RTip{}, RTip{}}

def t28_1407() -> RT:
  RNode{6622, 6655, RTip{}, RTip{}}

def t28_1408() -> RT:
  RNode{8448, 8449, RTip{}, RTip{}}

def t28_1409() -> RT:
  RNode{8468, 8468, RTip{}, RTip{}}

def t28_1410() -> RT:
  RNode{8485, 8485, RTip{}, RTip{}}

def t28_1411() -> RT:
  RNode{8494, 8494, RTip{}, RTip{}}

def t28_1403() -> RT:
  RNode{7009, 7018, RNode{4053, 4056, RNode{4030, 4037, RNode{3894, 3894, RTip{}, t28_1404()}, RNode{4039, 4044, RTip{}, t28_1405()}}, RNode{5741, 5741, RNode{4254, 4255, RTip{}, t28_1406()}, RNode{6464, 6464, RTip{}, t28_1407()}}}, RNode{8470, 8471, RNode{8451, 8454, RNode{7028, 7036, RTip{}, t28_1408()}, RNode{8456, 8457, RTip{}, t28_1409()}}, RNode{8487, 8487, RNode{8478, 8483, RTip{}, t28_1410()}, RNode{8489, 8489, RTip{}, t28_1411()}}}}

def t28_1413() -> RT:
  RNode{8586, 8587, RTip{}, RTip{}}

def t28_1414() -> RT:
  RNode{8609, 8610, RTip{}, RTip{}}

def t28_1415() -> RT:
  RNode{8623, 8653, RTip{}, RTip{}}

def t28_1416() -> RT:
  RNode{8661, 8691, RTip{}, RTip{}}

def t28_1417() -> RT:
  RNode{8994, 9000, RTip{}, RTip{}}

def t28_1418() -> RT:
  RNode{9140, 9179, RTip{}, RTip{}}

def t28_1419() -> RT:
  RNode{9372, 9449, RTip{}, RTip{}}

def t28_1412() -> RT:
  RNode{8656, 8657, RNode{8597, 8601, RNode{8524, 8525, RNode{8522, 8522, RTip{}, RTip{}}, RNode{8527, 8527, RTip{}, t28_1413()}}, RNode{8612, 8613, RNode{8604, 8607, RTip{}, t28_1414()}, RNode{8615, 8621, RTip{}, t28_1415()}}}, RNode{9003, 9083, RNode{8960, 8967, RNode{8659, 8659, RTip{}, t28_1416()}, RNode{8972, 8991, RTip{}, t28_1417()}}, RNode{9186, 9257, RNode{9085, 9114, RTip{}, t28_1418()}, RNode{9280, 9290, RTip{}, t28_1419()}}}}

def t28_1421() -> RT:
  RNode{9666, 9719, RTip{}, RTip{}}

def t28_1422() -> RT:
  RNode{10132, 10175, RTip{}, RTip{}}

def t28_1423() -> RT:
  RNode{11077, 11078, RTip{}, RTip{}}

def t28_1424() -> RT:
  RNode{11159, 11263, RTip{}, RTip{}}

def t28_1425() -> RT:
  RNode{11904, 11929, RTip{}, RTip{}}

def t28_1426() -> RT:
  RNode{12272, 12287, RTip{}, RTip{}}

def t28_1427() -> RT:
  RNode{12320, 12320, RTip{}, RTip{}}

def t28_1428() -> RT:
  RNode{12688, 12689, RTip{}, RTip{}}

def t28_1420() -> RT:
  RNode{11493, 11498, RNode{10240, 10495, RNode{9728, 9838, RNode{9656, 9664, RTip{}, t28_1421()}, RNode{9840, 10087, RTip{}, t28_1422()}}, RNode{11085, 11123, RNode{11008, 11055, RTip{}, t28_1423()}, RNode{11126, 11157, RTip{}, t28_1424()}}}, RNode{12292, 12292, RNode{11931, 12019, RNode{11856, 11857, RTip{}, t28_1425()}, RNode{12032, 12245, RTip{}, t28_1426()}}, RNode{12342, 12343, RNode{12306, 12307, RTip{}, t28_1427()}, RNode{12350, 12351, RTip{}, t28_1428()}}}}

def t28_1430() -> RT:
  RNode{12842, 12871, RTip{}, RTip{}}

def t28_1431() -> RT:
  RNode{12938, 12976, RTip{}, RTip{}}

def t28_1432() -> RT:
  RNode{42128, 42182, RTip{}, RTip{}}

def t28_1433() -> RT:
  RNode{43065, 43065, RTip{}, RTip{}}

def t28_1434() -> RT:
  RNode{64975, 64975, RTip{}, RTip{}}

def t28_1435() -> RT:
  RNode{65512, 65512, RTip{}, RTip{}}

def t28_1436() -> RT:
  RNode{65847, 65855, RTip{}, RTip{}}

def t28_1429() -> RT:
  RNode{43048, 43051, RNode{12880, 12880, RNode{12783, 12783, RNode{12736, 12773, RTip{}, RTip{}}, RNode{12800, 12830, RTip{}, t28_1430()}}, RNode{12992, 13311, RNode{12896, 12927, RTip{}, t28_1431()}, RNode{19904, 19967, RTip{}, t28_1432()}}}, RNode{65021, 65023, RNode{43639, 43641, RNode{43062, 43063, RTip{}, t28_1433()}, RNode{64832, 64847, RTip{}, t28_1434()}}, RNode{65517, 65518, RNode{65508, 65508, RTip{}, t28_1435()}, RNode{65532, 65533, RTip{}, t28_1436()}}}}

def t28_1438() -> RT:
  RNode{65936, 65948, RTip{}, RTip{}}

def t28_1439() -> RT:
  RNode{67703, 67704, RTip{}, RTip{}}

def t28_1440() -> RT:
  RNode{73685, 73692, RTip{}, RTip{}}

def t28_1441() -> RT:
  RNode{92997, 92997, RTip{}, RTip{}}

def t28_1442() -> RT:
  RNode{118016, 118451, RTip{}, RTip{}}

def t28_1443() -> RT:
  RNode{119040, 119078, RTip{}, RTip{}}

def t28_1444() -> RT:
  RNode{119171, 119172, RTip{}, RTip{}}

def t28_1445() -> RT:
  RNode{119296, 119361, RTip{}, RTip{}}

def t28_1437() -> RT:
  RNode{113820, 113820, RNode{68296, 68296, RNode{65952, 65952, RNode{65932, 65934, RTip{}, t28_1438()}, RNode{66000, 66044, RTip{}, t28_1439()}}, RNode{73697, 73713, RNode{71487, 71487, RTip{}, t28_1440()}, RNode{92988, 92991, RTip{}, t28_1441()}}}, RNode{119081, 119140, RNode{118608, 118723, RNode{117760, 117999, RTip{}, t28_1442()}, RNode{118784, 119029, RTip{}, t28_1443()}}, RNode{119180, 119209, RNode{119146, 119148, RTip{}, t28_1444()}, RNode{119214, 119274, RTip{}, t28_1445()}}}}

def t28_1447() -> RT:
  RNode{121453, 121460, RTip{}, RTip{}}

def t28_1448() -> RT:
  RNode{123215, 123215, RTip{}, RTip{}}

def t28_1449() -> RT:
  RNode{126976, 127019, RTip{}, RTip{}}

def t28_1450() -> RT:
  RNode{127153, 127167, RTip{}, RTip{}}

def t28_1451() -> RT:
  RNode{127245, 127405, RTip{}, RTip{}}

def t28_1452() -> RT:
  RNode{127552, 127560, RTip{}, RTip{}}

def t28_1453() -> RT:
  RNode{127744, 127994, RTip{}, RTip{}}

def t28_1446() -> RT:
  RNode{127024, 127123, RNode{121462, 121475, RNode{120832, 121343, RNode{119552, 119638, RTip{}, RTip{}}, RNode{121399, 121402, RTip{}, t28_1447()}}, RNode{126124, 126124, RNode{121477, 121478, RTip{}, t28_1448()}, RNode{126254, 126254, RTip{}, t28_1449()}}}, RNode{127462, 127490, RNode{127169, 127183, RNode{127136, 127150, RTip{}, t28_1450()}, RNode{127185, 127221, RTip{}, t28_1451()}}, RNode{127568, 127569, RNode{127504, 127547, RTip{}, t28_1452()}, RNode{127584, 127589, RTip{}, t28_1453()}}}}

def t28_1455() -> RT:
  RNode{128752, 128764, RTip{}, RTip{}}

def t28_1456() -> RT:
  RNode{128992, 129003, RTip{}, RTip{}}

def t28_1457() -> RT:
  RNode{129040, 129095, RTip{}, RTip{}}

def t28_1458() -> RT:
  RNode{129168, 129197, RTip{}, RTip{}}

def t28_1459() -> RT:
  RNode{129280, 129619, RTip{}, RTip{}}

def t28_1460() -> RT:
  RNode{129664, 129673, RTip{}, RTip{}}

def t28_1461() -> RT:
  RNode{129759, 129769, RTip{}, RTip{}}

def t28_1462() -> RT:
  RNode{129940, 130031, RTip{}, RTip{}}

def t28_1454() -> RT:
  RNode{129200, 129211, RNode{129008, 129008, RNode{128768, 128886, RNode{128732, 128748, RTip{}, t28_1455()}, RNode{128891, 128985, RTip{}, t28_1456()}}, RNode{129104, 129113, RNode{129024, 129035, RTip{}, t28_1457()}, RNode{129120, 129159, RTip{}, t28_1458()}}}, RNode{129679, 129734, RNode{129632, 129645, RNode{129216, 129217, RTip{}, t28_1459()}, RNode{129648, 129660, RTip{}, t28_1460()}}, RNode{129776, 129784, RNode{129742, 129756, RTip{}, t28_1461()}, RNode{129792, 129938, RTip{}, t28_1462()}}}}

def t28() -> RT:
  RNode{12694, 12703, RNode{8506, 8507, RNode{3892, 3892, t28_1395(), t28_1403()}, RNode{9472, 9654, t28_1412(), t28_1420()}}, RNode{119365, 119365, RNode{65913, 65929, t28_1429(), t28_1437()}, RNode{128000, 128727, t28_1446(), t28_1454()}}}

def up_28(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t28(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t28(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t28(), True{}, RTip{}, RTip{}}

# \p{Z}: 8 ranges
def t29_1463() -> RT:
  RNode{12288, 12288, RTip{}, RTip{}}

def t29() -> RT:
  RNode{8192, 8202, RNode{160, 160, RNode{32, 32, RTip{}, RTip{}}, RNode{5760, 5760, RTip{}, RTip{}}}, RNode{8239, 8239, RNode{8232, 8233, RTip{}, RTip{}}, RNode{8287, 8287, RTip{}, t29_1463()}}}

def up_29(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t29(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t29(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t29(), True{}, RTip{}, RTip{}}

# \p{Zs}: 7 ranges
def t30() -> RT:
  RNode{8192, 8202, RNode{160, 160, RNode{32, 32, RTip{}, RTip{}}, RNode{5760, 5760, RTip{}, RTip{}}}, RNode{8287, 8287, RNode{8239, 8239, RTip{}, RTip{}}, RNode{12288, 12288, RTip{}, RTip{}}}}

def up_30(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t30(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t30(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t30(), True{}, RTip{}, RTip{}}

# \p{Zl}: 1 ranges
def t31() -> RT:
  RNode{8232, 8232, RTip{}, RTip{}}

def up_31(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t31(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t31(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t31(), True{}, RTip{}, RTip{}}

# \p{Zp}: 1 ranges
def t32() -> RT:
  RNode{8233, 8233, RTip{}, RTip{}}

def up_32(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t32(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t32(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t32(), True{}, RTip{}, RTip{}}

# \p{C}: 736 ranges
def t33_1465() -> RT:
  RNode{127, 159, RNode{0, 31, RTip{}, RTip{}}, RNode{173, 173, RTip{}, RNode{888, 889, RTip{}, RTip{}}}}

def t33_1466() -> RT:
  RNode{930, 930, RNode{907, 907, RTip{}, RNode{909, 909, RTip{}, RTip{}}}, RNode{1328, 1328, RTip{}, RNode{1367, 1368, RTip{}, RTip{}}}}

def t33_1467() -> RT:
  RNode{1515, 1518, RNode{1424, 1424, RTip{}, RNode{1480, 1487, RTip{}, RTip{}}}, RNode{1525, 1541, RTip{}, RNode{1564, 1564, RTip{}, RTip{}}}}

def t33_1468() -> RT:
  RNode{1970, 1983, RNode{1806, 1807, RTip{}, RNode{1867, 1868, RTip{}, RTip{}}}, RNode{2043, 2044, RTip{}, RNode{2094, 2095, RTip{}, RTip{}}}}

def t33_1469() -> RT:
  RNode{2143, 2143, RNode{2140, 2141, RTip{}, RTip{}}, RNode{2155, 2159, RTip{}, RNode{2191, 2198, RTip{}, RTip{}}}}

def t33_1470() -> RT:
  RNode{2449, 2450, RNode{2436, 2436, RTip{}, RNode{2445, 2446, RTip{}, RTip{}}}, RNode{2473, 2473, RTip{}, RNode{2481, 2481, RTip{}, RTip{}}}}

def t33_1471() -> RT:
  RNode{2505, 2506, RNode{2490, 2491, RTip{}, RNode{2501, 2502, RTip{}, RTip{}}}, RNode{2511, 2518, RTip{}, RNode{2520, 2523, RTip{}, RTip{}}}}

def t33_1472() -> RT:
  RNode{2564, 2564, RNode{2532, 2533, RTip{}, RNode{2559, 2560, RTip{}, RTip{}}}, RNode{2571, 2574, RTip{}, RNode{2577, 2578, RTip{}, RTip{}}}}

def t33_1473() -> RT:
  RNode{2612, 2612, RNode{2609, 2609, RTip{}, RTip{}}, RNode{2615, 2615, RTip{}, RNode{2618, 2619, RTip{}, RTip{}}}}

def t33_1474() -> RT:
  RNode{2638, 2640, RNode{2627, 2630, RTip{}, RNode{2633, 2634, RTip{}, RTip{}}}, RNode{2642, 2648, RTip{}, RNode{2653, 2653, RTip{}, RTip{}}}}

def t33_1475() -> RT:
  RNode{2702, 2702, RNode{2679, 2688, RTip{}, RNode{2692, 2692, RTip{}, RTip{}}}, RNode{2706, 2706, RTip{}, RNode{2729, 2729, RTip{}, RTip{}}}}

def t33_1476() -> RT:
  RNode{2758, 2758, RNode{2740, 2740, RTip{}, RNode{2746, 2747, RTip{}, RTip{}}}, RNode{2762, 2762, RTip{}, RNode{2766, 2767, RTip{}, RTip{}}}}

def t33_1477() -> RT:
  RNode{2802, 2808, RNode{2788, 2789, RTip{}, RTip{}}, RNode{2816, 2816, RTip{}, RNode{2820, 2820, RTip{}, RTip{}}}}

def t33_1478() -> RT:
  RNode{2865, 2865, RNode{2833, 2834, RTip{}, RNode{2857, 2857, RTip{}, RTip{}}}, RNode{2868, 2868, RTip{}, RNode{2874, 2875, RTip{}, RTip{}}}}

def t33_1479() -> RT:
  RNode{2904, 2907, RNode{2889, 2890, RTip{}, RNode{2894, 2900, RTip{}, RTip{}}}, RNode{2910, 2910, RTip{}, RNode{2916, 2917, RTip{}, RTip{}}}}

def t33_1480() -> RT:
  RNode{2961, 2961, RNode{2948, 2948, RTip{}, RNode{2955, 2957, RTip{}, RTip{}}}, RNode{2966, 2968, RTip{}, RNode{2971, 2971, RTip{}, RTip{}}}}

def t33_1464() -> RT:
  RNode{2601, 2601, RNode{2111, 2111, RNode{1419, 1420, RNode{896, 899, t33_1465(), t33_1466()}, RNode{1757, 1757, t33_1467(), t33_1468()}}, RNode{2483, 2485, RNode{2274, 2274, t33_1469(), t33_1470()}, RNode{2526, 2526, t33_1471(), t33_1472()}}}, RNode{2769, 2783, RNode{2655, 2661, RNode{2621, 2621, t33_1473(), t33_1474()}, RNode{2737, 2737, t33_1475(), t33_1476()}}, RNode{2885, 2886, RNode{2829, 2830, t33_1477(), t33_1478()}, RNode{2936, 2945, t33_1479(), t33_1480()}}}}

def t33_1482() -> RT:
  RNode{2981, 2983, RNode{2976, 2978, RTip{}, RTip{}}, RNode{2987, 2989, RTip{}, RNode{3002, 3005, RTip{}, RTip{}}}}

def t33_1483() -> RT:
  RNode{3025, 3030, RNode{3017, 3017, RTip{}, RNode{3022, 3023, RTip{}, RTip{}}}, RNode{3032, 3045, RTip{}, RNode{3067, 3071, RTip{}, RTip{}}}}

def t33_1484() -> RT:
  RNode{3130, 3131, RNode{3089, 3089, RTip{}, RNode{3113, 3113, RTip{}, RTip{}}}, RNode{3141, 3141, RTip{}, RNode{3145, 3145, RTip{}, RTip{}}}}

def t33_1485() -> RT:
  RNode{3166, 3167, RNode{3159, 3159, RTip{}, RNode{3163, 3164, RTip{}, RTip{}}}, RNode{3172, 3173, RTip{}, RNode{3184, 3190, RTip{}, RTip{}}}}

def t33_1486() -> RT:
  RNode{3241, 3241, RNode{3217, 3217, RTip{}, RTip{}}, RNode{3252, 3252, RTip{}, RNode{3258, 3259, RTip{}, RTip{}}}}

def t33_1487() -> RT:
  RNode{3287, 3292, RNode{3273, 3273, RTip{}, RNode{3278, 3284, RTip{}, RTip{}}}, RNode{3295, 3295, RTip{}, RNode{3300, 3301, RTip{}, RTip{}}}}

def t33_1488() -> RT:
  RNode{3345, 3345, RNode{3316, 3327, RTip{}, RNode{3341, 3341, RTip{}, RTip{}}}, RNode{3397, 3397, RTip{}, RNode{3401, 3401, RTip{}, RTip{}}}}

def t33_1489() -> RT:
  RNode{3460, 3460, RNode{3428, 3429, RTip{}, RNode{3456, 3456, RTip{}, RTip{}}}, RNode{3479, 3481, RTip{}, RNode{3506, 3506, RTip{}, RTip{}}}}

def t33_1490() -> RT:
  RNode{3527, 3529, RNode{3518, 3519, RTip{}, RTip{}}, RNode{3531, 3534, RTip{}, RNode{3541, 3541, RTip{}, RTip{}}}}

def t33_1491() -> RT:
  RNode{3573, 3584, RNode{3552, 3557, RTip{}, RNode{3568, 3569, RTip{}, RTip{}}}, RNode{3643, 3646, RTip{}, RNode{3676, 3712, RTip{}, RTip{}}}}

def t33_1492() -> RT:
  RNode{3748, 3748, RNode{3717, 3717, RTip{}, RNode{3723, 3723, RTip{}, RTip{}}}, RNode{3750, 3750, RTip{}, RNode{3774, 3775, RTip{}, RTip{}}}}

def t33_1493() -> RT:
  RNode{3802, 3803, RNode{3783, 3783, RTip{}, RNode{3791, 3791, RTip{}, RTip{}}}, RNode{3808, 3839, RTip{}, RNode{3912, 3912, RTip{}, RTip{}}}}

def t33_1494() -> RT:
  RNode{4029, 4029, RNode{3992, 3992, RTip{}, RTip{}}, RNode{4045, 4045, RTip{}, RNode{4059, 4095, RTip{}, RTip{}}}}

def t33_1495() -> RT:
  RNode{4681, 4681, RNode{4296, 4300, RTip{}, RNode{4302, 4303, RTip{}, RTip{}}}, RNode{4686, 4687, RTip{}, RNode{4695, 4695, RTip{}, RTip{}}}}

def t33_1496() -> RT:
  RNode{4750, 4751, RNode{4702, 4703, RTip{}, RNode{4745, 4745, RTip{}, RTip{}}}, RNode{4785, 4785, RTip{}, RNode{4790, 4791, RTip{}, RTip{}}}}

def t33_1497() -> RT:
  RNode{4823, 4823, RNode{4801, 4801, RTip{}, RNode{4806, 4807, RTip{}, RTip{}}}, RNode{4881, 4881, RTip{}, RNode{4886, 4887, RTip{}, RTip{}}}}

def t33_1481() -> RT:
  RNode{3516, 3516, RNode{3213, 3213, RNode{3085, 3085, RNode{3011, 3013, t33_1482(), t33_1483()}, RNode{3150, 3156, t33_1484(), t33_1485()}}, RNode{3312, 3312, RNode{3269, 3269, t33_1486(), t33_1487()}, RNode{3408, 3411, t33_1488(), t33_1489()}}}, RNode{3949, 3952, RNode{3715, 3715, RNode{3543, 3543, t33_1490(), t33_1491()}, RNode{3781, 3781, t33_1492(), t33_1493()}}, RNode{4697, 4697, RNode{4294, 4294, t33_1494(), t33_1495()}, RNode{4799, 4799, t33_1496(), t33_1497()}}}}

def t33_1499() -> RT:
  RNode{5018, 5023, RNode{4989, 4991, RTip{}, RTip{}}, RNode{5110, 5111, RTip{}, RNode{5118, 5119, RTip{}, RTip{}}}}

def t33_1500() -> RT:
  RNode{5943, 5951, RNode{5881, 5887, RTip{}, RNode{5910, 5918, RTip{}, RTip{}}}, RNode{5972, 5983, RTip{}, RNode{5997, 5997, RTip{}, RTip{}}}}

def t33_1501() -> RT:
  RNode{6122, 6127, RNode{6004, 6015, RTip{}, RNode{6110, 6111, RTip{}, RTip{}}}, RNode{6138, 6143, RTip{}, RNode{6158, 6158, RTip{}, RTip{}}}}

def t33_1502() -> RT:
  RNode{6390, 6399, RNode{6265, 6271, RTip{}, RNode{6315, 6319, RTip{}, RTip{}}}, RNode{6431, 6431, RTip{}, RNode{6444, 6447, RTip{}, RTip{}}}}

def t33_1503() -> RT:
  RNode{6510, 6511, RNode{6465, 6467, RTip{}, RTip{}}, RNode{6517, 6527, RTip{}, RNode{6572, 6575, RTip{}, RTip{}}}}

def t33_1504() -> RT:
  RNode{6751, 6751, RNode{6619, 6621, RTip{}, RNode{6684, 6685, RTip{}, RTip{}}}, RNode{6781, 6782, RTip{}, RNode{6794, 6799, RTip{}, RTip{}}}}

def t33_1505() -> RT:
  RNode{6989, 6989, RNode{6830, 6831, RTip{}, RNode{6863, 6911, RTip{}, RTip{}}}, RNode{7156, 7163, RTip{}, RNode{7224, 7226, RTip{}, RTip{}}}}

def t33_1506() -> RT:
  RNode{7368, 7375, RNode{7307, 7311, RTip{}, RNode{7355, 7356, RTip{}, RTip{}}}, RNode{7419, 7423, RTip{}, RNode{7958, 7959, RTip{}, RTip{}}}}

def t33_1507() -> RT:
  RNode{8014, 8015, RNode{8006, 8007, RTip{}, RTip{}}, RNode{8024, 8024, RTip{}, RNode{8026, 8026, RTip{}, RTip{}}}}

def t33_1508() -> RT:
  RNode{8117, 8117, RNode{8030, 8030, RTip{}, RNode{8062, 8063, RTip{}, RTip{}}}, RNode{8133, 8133, RTip{}, RNode{8148, 8149, RTip{}, RTip{}}}}

def t33_1509() -> RT:
  RNode{8191, 8191, RNode{8176, 8177, RTip{}, RNode{8181, 8181, RTip{}, RTip{}}}, RNode{8203, 8207, RTip{}, RNode{8234, 8238, RTip{}, RTip{}}}}

def t33_1510() -> RT:
  RNode{8349, 8351, RNode{8306, 8307, RTip{}, RNode{8335, 8335, RTip{}, RTip{}}}, RNode{8385, 8399, RTip{}, RNode{8433, 8447, RTip{}, RTip{}}}}

def t33_1511() -> RT:
  RNode{9291, 9311, RNode{9258, 9279, RTip{}, RTip{}}, RNode{11124, 11125, RTip{}, RNode{11158, 11158, RTip{}, RTip{}}}}

def t33_1512() -> RT:
  RNode{11566, 11567, RNode{11558, 11558, RTip{}, RNode{11560, 11564, RTip{}, RTip{}}}, RNode{11624, 11630, RTip{}, RNode{11633, 11646, RTip{}, RTip{}}}}

def t33_1513() -> RT:
  RNode{11703, 11703, RNode{11687, 11687, RTip{}, RNode{11695, 11695, RTip{}, RTip{}}}, RNode{11711, 11711, RTip{}, RNode{11719, 11719, RTip{}, RTip{}}}}

def t33_1514() -> RT:
  RNode{11870, 11903, RNode{11735, 11735, RTip{}, RNode{11743, 11743, RTip{}, RTip{}}}, RNode{11930, 11930, RTip{}, RNode{12020, 12031, RTip{}, RTip{}}}}

def t33_1498() -> RT:
  RNode{7966, 7967, RNode{6460, 6463, RNode{6001, 6001, RNode{5789, 5791, t33_1499(), t33_1500()}, RNode{6170, 6175, t33_1501(), t33_1502()}}, RNode{6810, 6815, RNode{6602, 6607, t33_1503(), t33_1504()}, RNode{7242, 7244, t33_1505(), t33_1506()}}}, RNode{8588, 8591, RNode{8156, 8156, RNode{8028, 8028, t33_1507(), t33_1508()}, RNode{8288, 8303, t33_1509(), t33_1510()}}, RNode{11671, 11679, RNode{11508, 11512, t33_1511(), t33_1512()}, RNode{11727, 11727, t33_1513(), t33_1514()}}}}

def t33_1516() -> RT:
  RNode{12439, 12440, RNode{12352, 12352, RTip{}, RTip{}}, RNode{12544, 12548, RTip{}, RNode{12592, 12592, RTip{}, RTip{}}}}

def t33_1517() -> RT:
  RNode{42125, 42127, RNode{12774, 12782, RTip{}, RNode{12831, 12831, RTip{}, RTip{}}}, RNode{42183, 42191, RTip{}, RNode{42540, 42559, RTip{}, RTip{}}}}

def t33_1518() -> RT:
  RNode{42964, 42964, RNode{42958, 42959, RTip{}, RNode{42962, 42962, RTip{}, RTip{}}}, RNode{42973, 42993, RTip{}, RNode{43053, 43055, RTip{}, RTip{}}}}

def t33_1519() -> RT:
  RNode{43226, 43231, RNode{43128, 43135, RTip{}, RNode{43206, 43213, RTip{}, RTip{}}}, RNode{43348, 43358, RTip{}, RNode{43389, 43391, RTip{}, RTip{}}}}

def t33_1520() -> RT:
  RNode{43519, 43519, RNode{43482, 43485, RTip{}, RTip{}}, RNode{43575, 43583, RTip{}, RNode{43598, 43599, RTip{}, RTip{}}}}

def t33_1521() -> RT:
  RNode{43783, 43784, RNode{43715, 43738, RTip{}, RNode{43767, 43776, RTip{}, RTip{}}}, RNode{43791, 43792, RTip{}, RNode{43799, 43807, RTip{}, RTip{}}}}

def t33_1522() -> RT:
  RNode{44014, 44015, RNode{43823, 43823, RTip{}, RNode{43884, 43887, RTip{}, RTip{}}}, RNode{44026, 44031, RTip{}, RNode{55204, 55215, RTip{}, RTip{}}}}

def t33_1523() -> RT:
  RNode{64218, 64255, RNode{55292, 63743, RTip{}, RNode{64110, 64111, RTip{}, RTip{}}}, RNode{64263, 64274, RTip{}, RNode{64280, 64284, RTip{}, RTip{}}}}

def t33_1524() -> RT:
  RNode{64319, 64319, RNode{64317, 64317, RTip{}, RTip{}}, RNode{64322, 64322, RTip{}, RNode{64325, 64325, RTip{}, RTip{}}}}

def t33_1525() -> RT:
  RNode{64976, 65007, RNode{64912, 64913, RTip{}, RNode{64968, 64974, RTip{}, RTip{}}}, RNode{65050, 65055, RTip{}, RNode{65107, 65107, RTip{}, RTip{}}}}

def t33_1526() -> RT:
  RNode{65277, 65280, RNode{65132, 65135, RTip{}, RNode{65141, 65141, RTip{}, RTip{}}}, RNode{65471, 65473, RTip{}, RNode{65480, 65481, RTip{}, RTip{}}}}

def t33_1527() -> RT:
  RNode{65511, 65511, RNode{65496, 65497, RTip{}, RNode{65501, 65503, RTip{}, RTip{}}}, RNode{65519, 65531, RTip{}, RNode{65534, 65535, RTip{}, RTip{}}}}

def t33_1528() -> RT:
  RNode{65595, 65595, RNode{65575, 65575, RTip{}, RTip{}}, RNode{65598, 65598, RTip{}, RNode{65614, 65615, RTip{}, RTip{}}}}

def t33_1529() -> RT:
  RNode{65844, 65846, RNode{65787, 65791, RTip{}, RNode{65795, 65798, RTip{}, RTip{}}}, RNode{65935, 65935, RTip{}, RNode{65949, 65951, RTip{}, RTip{}}}}

def t33_1530() -> RT:
  RNode{66257, 66271, RNode{66046, 66175, RTip{}, RNode{66205, 66207, RTip{}, RTip{}}}, RNode{66300, 66303, RTip{}, RNode{66340, 66348, RTip{}, RTip{}}}}

def t33_1531() -> RT:
  RNode{66500, 66503, RNode{66427, 66431, RTip{}, RNode{66462, 66462, RTip{}, RTip{}}}, RNode{66518, 66559, RTip{}, RNode{66718, 66719, RTip{}, RTip{}}}}

def t33_1515() -> RT:
  RNode{64311, 64311, RNode{43470, 43470, RNode{42744, 42751, RNode{12687, 12687, t33_1516(), t33_1517()}, RNode{43066, 43071, t33_1518(), t33_1519()}}, RNode{43815, 43815, RNode{43610, 43611, t33_1520(), t33_1521()}, RNode{55239, 55242, t33_1522(), t33_1523()}}}, RNode{65548, 65548, RNode{65127, 65127, RNode{64451, 64466, t33_1524(), t33_1525()}, RNode{65488, 65489, t33_1526(), t33_1527()}}, RNode{65953, 65999, RNode{65630, 65663, t33_1528(), t33_1529()}, RNode{66379, 66383, t33_1530(), t33_1531()}}}}

def t33_1533() -> RT:
  RNode{66812, 66815, RNode{66772, 66775, RTip{}, RTip{}}, RNode{66856, 66863, RTip{}, RNode{66916, 66926, RTip{}, RTip{}}}}

def t33_1534() -> RT:
  RNode{66966, 66966, RNode{66955, 66955, RTip{}, RNode{66963, 66963, RTip{}, RTip{}}}, RNode{66978, 66978, RTip{}, RNode{66994, 66994, RTip{}, RTip{}}}}

def t33_1535() -> RT:
  RNode{67383, 67391, RNode{67005, 67007, RTip{}, RNode{67060, 67071, RTip{}, RTip{}}}, RNode{67414, 67423, RTip{}, RNode{67432, 67455, RTip{}, RTip{}}}}

def t33_1536() -> RT:
  RNode{67590, 67591, RNode{67505, 67505, RTip{}, RNode{67515, 67583, RTip{}, RTip{}}}, RNode{67593, 67593, RTip{}, RNode{67638, 67638, RTip{}, RTip{}}}}

def t33_1537() -> RT:
  RNode{67670, 67670, RNode{67645, 67646, RTip{}, RTip{}}, RNode{67743, 67750, RTip{}, RNode{67760, 67807, RTip{}, RTip{}}}}

def t33_1538() -> RT:
  RNode{67898, 67902, RNode{67830, 67834, RTip{}, RNode{67868, 67870, RTip{}, RTip{}}}, RNode{67904, 67967, RTip{}, RNode{68024, 68027, RTip{}, RTip{}}}}

def t33_1539() -> RT:
  RNode{68116, 68116, RNode{68100, 68100, RTip{}, RNode{68103, 68107, RTip{}, RTip{}}}, RNode{68120, 68120, RTip{}, RNode{68150, 68151, RTip{}, RTip{}}}}

def t33_1540() -> RT:
  RNode{68256, 68287, RNode{68169, 68175, RTip{}, RNode{68185, 68191, RTip{}, RTip{}}}, RNode{68327, 68330, RTip{}, RNode{68343, 68351, RTip{}, RTip{}}}}

def t33_1541() -> RT:
  RNode{68467, 68471, RNode{68438, 68439, RTip{}, RTip{}}, RNode{68498, 68504, RTip{}, RNode{68509, 68520, RTip{}, RTip{}}}}

def t33_1542() -> RT:
  RNode{68851, 68857, RNode{68681, 68735, RTip{}, RNode{68787, 68799, RTip{}, RTip{}}}, RNode{68904, 68911, RTip{}, RNode{68922, 68927, RTip{}, RTip{}}}}

def t33_1543() -> RT:
  RNode{69247, 69247, RNode{68998, 69005, RTip{}, RNode{69008, 69215, RTip{}, RTip{}}}, RNode{69290, 69290, RTip{}, RNode{69294, 69295, RTip{}, RTip{}}}}

def t33_1544() -> RT:
  RNode{69466, 69487, RNode{69317, 69371, RTip{}, RNode{69416, 69423, RTip{}, RTip{}}}, RNode{69514, 69551, RTip{}, RNode{69580, 69599, RTip{}, RTip{}}}}

def t33_1545() -> RT:
  RNode{69750, 69758, RNode{69710, 69713, RTip{}, RTip{}}, RNode{69821, 69821, RTip{}, RNode{69827, 69839, RTip{}, RTip{}}}}

def t33_1546() -> RT:
  RNode{69960, 69967, RNode{69882, 69887, RTip{}, RNode{69941, 69941, RTip{}, RTip{}}}, RNode{70007, 70015, RTip{}, RNode{70112, 70112, RTip{}, RTip{}}}}

def t33_1547() -> RT:
  RNode{70279, 70279, RNode{70162, 70162, RTip{}, RNode{70210, 70271, RTip{}, RTip{}}}, RNode{70281, 70281, RTip{}, RNode{70286, 70286, RTip{}, RTip{}}}}

def t33_1548() -> RT:
  RNode{70394, 70399, RNode{70314, 70319, RTip{}, RNode{70379, 70383, RTip{}, RTip{}}}, RNode{70404, 70404, RTip{}, RNode{70413, 70414, RTip{}, RTip{}}}}

def t33_1532() -> RT:
  RNode{68406, 68408, RNode{67641, 67643, RNode{67002, 67002, RNode{66939, 66939, t33_1533(), t33_1534()}, RNode{67462, 67462, t33_1535(), t33_1536()}}, RNode{68048, 68049, RNode{67827, 67827, t33_1537(), t33_1538()}, RNode{68155, 68158, t33_1539(), t33_1540()}}}, RNode{69623, 69631, RNode{68966, 68968, RNode{68528, 68607, t33_1541(), t33_1542()}, RNode{69298, 69313, t33_1543(), t33_1544()}}, RNode{70133, 70143, RNode{69865, 69871, t33_1545(), t33_1546()}, RNode{70302, 70302, t33_1547(), t33_1548()}}}}

def t33_1550() -> RT:
  RNode{70449, 70449, RNode{70441, 70441, RTip{}, RTip{}}, RNode{70452, 70452, RTip{}, RNode{70458, 70458, RTip{}, RTip{}}}}

def t33_1551() -> RT:
  RNode{70481, 70486, RNode{70473, 70474, RTip{}, RNode{70478, 70479, RTip{}, RTip{}}}, RNode{70488, 70492, RTip{}, RNode{70500, 70501, RTip{}, RTip{}}}}

def t33_1552() -> RT:
  RNode{70540, 70541, RNode{70517, 70527, RTip{}, RNode{70538, 70538, RTip{}, RTip{}}}, RNode{70543, 70543, RTip{}, RNode{70582, 70582, RTip{}, RTip{}}}}

def t33_1553() -> RT:
  RNode{70603, 70603, RNode{70595, 70596, RTip{}, RNode{70598, 70598, RTip{}, RTip{}}}, RNode{70614, 70614, RTip{}, RNode{70617, 70624, RTip{}, RTip{}}}}

def t33_1554() -> RT:
  RNode{70754, 70783, RNode{70748, 70748, RTip{}, RTip{}}, RNode{70856, 70863, RTip{}, RNode{70874, 71039, RTip{}, RTip{}}}}

def t33_1555() -> RT:
  RNode{71258, 71263, RNode{71134, 71167, RTip{}, RNode{71237, 71247, RTip{}, RTip{}}}, RNode{71277, 71295, RTip{}, RNode{71354, 71359, RTip{}, RTip{}}}}

def t33_1556() -> RT:
  RNode{71468, 71471, RNode{71396, 71423, RTip{}, RNode{71451, 71452, RTip{}, RTip{}}}, RNode{71495, 71679, RTip{}, RNode{71740, 71839, RTip{}, RTip{}}}}

def t33_1557() -> RT:
  RNode{71956, 71956, RNode{71943, 71944, RTip{}, RNode{71946, 71947, RTip{}, RTip{}}}, RNode{71959, 71959, RTip{}, RNode{71990, 71990, RTip{}, RTip{}}}}

def t33_1558() -> RT:
  RNode{72026, 72095, RNode{72007, 72015, RTip{}, RTip{}}, RNode{72104, 72105, RTip{}, RNode{72152, 72153, RTip{}, RTip{}}}}

def t33_1559() -> RT:
  RNode{72441, 72447, RNode{72264, 72271, RTip{}, RNode{72355, 72367, RTip{}, RTip{}}}, RNode{72458, 72639, RTip{}, RNode{72674, 72687, RTip{}, RTip{}}}}

def t33_1560() -> RT:
  RNode{72774, 72783, RNode{72713, 72713, RTip{}, RNode{72759, 72759, RTip{}, RTip{}}}, RNode{72813, 72815, RTip{}, RNode{72848, 72849, RTip{}, RTip{}}}}

def t33_1561() -> RT:
  RNode{72970, 72970, RNode{72887, 72959, RTip{}, RNode{72967, 72967, RTip{}, RTip{}}}, RNode{73015, 73017, RTip{}, RNode{73019, 73019, RTip{}, RTip{}}}}

def t33_1562() -> RT:
  RNode{73050, 73055, RNode{73032, 73039, RTip{}, RTip{}}, RNode{73062, 73062, RTip{}, RNode{73065, 73065, RTip{}, RTip{}}}}

def t33_1563() -> RT:
  RNode{73130, 73439, RNode{73106, 73106, RTip{}, RNode{73113, 73119, RTip{}, RTip{}}}, RNode{73465, 73471, RTip{}, RNode{73489, 73489, RTip{}, RTip{}}}}

def t33_1564() -> RT:
  RNode{73714, 73726, RNode{73563, 73647, RTip{}, RNode{73649, 73663, RTip{}, RTip{}}}, RNode{74650, 74751, RTip{}, RNode{74863, 74863, RTip{}, RTip{}}}}

def t33_1565() -> RT:
  RNode{78896, 78911, RNode{75076, 77711, RTip{}, RNode{77811, 77823, RTip{}, RTip{}}}, RNode{78934, 78943, RTip{}, RNode{82939, 82943, RTip{}, RTip{}}}}

def t33_1549() -> RT:
  RNode{71993, 71994, RNode{70627, 70655, RNode{70509, 70511, RNode{70469, 70470, t33_1550(), t33_1551()}, RNode{70593, 70593, t33_1552(), t33_1553()}}, RNode{71370, 71375, RNode{71094, 71095, t33_1554(), t33_1555()}, RNode{71923, 71934, t33_1556(), t33_1557()}}}, RNode{73022, 73022, RNode{72698, 72703, RNode{72165, 72191, t33_1558(), t33_1559()}, RNode{72872, 72872, t33_1560(), t33_1561()}}, RNode{73531, 73533, RNode{73103, 73103, t33_1562(), t33_1563()}, RNode{74869, 74879, t33_1564(), t33_1565()}}}}

def t33_1567() -> RT:
  RNode{92729, 92735, RNode{90426, 92159, RTip{}, RTip{}}, RNode{92767, 92767, RTip{}, RNode{92778, 92781, RTip{}, RTip{}}}}

def t33_1568() -> RT:
  RNode{92918, 92927, RNode{92874, 92879, RTip{}, RNode{92910, 92911, RTip{}, RTip{}}}, RNode{92998, 93007, RTip{}, RNode{93018, 93018, RTip{}, RTip{}}}}

def t33_1569() -> RT:
  RNode{93562, 93759, RNode{93048, 93052, RTip{}, RNode{93072, 93503, RTip{}, RTip{}}}, RNode{93851, 93951, RTip{}, RNode{94027, 94030, RTip{}, RTip{}}}}

def t33_1570() -> RT:
  RNode{94194, 94207, RNode{94112, 94175, RTip{}, RNode{94181, 94191, RTip{}, RTip{}}}, RNode{100344, 100351, RTip{}, RNode{101590, 101630, RTip{}, RTip{}}}}

def t33_1571() -> RT:
  RNode{110588, 110588, RNode{110580, 110580, RTip{}, RTip{}}, RNode{110591, 110591, RTip{}, RNode{110883, 110897, RTip{}, RTip{}}}}

def t33_1572() -> RT:
  RNode{110952, 110959, RNode{110931, 110932, RTip{}, RNode{110934, 110947, RTip{}, RTip{}}}, RNode{111356, 113663, RTip{}, RNode{113771, 113775, RTip{}, RTip{}}}}

def t33_1573() -> RT:
  RNode{113824, 117759, RNode{113801, 113807, RTip{}, RNode{113818, 113819, RTip{}, RTip{}}}, RNode{118010, 118015, RTip{}, RNode{118452, 118527, RTip{}, RTip{}}}}

def t33_1574() -> RT:
  RNode{119030, 119039, RNode{118599, 118607, RTip{}, RNode{118724, 118783, RTip{}, RTip{}}}, RNode{119079, 119080, RTip{}, RNode{119155, 119162, RTip{}, RTip{}}}}

def t33_1575() -> RT:
  RNode{119508, 119519, RNode{119366, 119487, RTip{}, RTip{}}, RNode{119540, 119551, RTip{}, RNode{119639, 119647, RTip{}, RTip{}}}}

def t33_1576() -> RT:
  RNode{119968, 119969, RNode{119893, 119893, RTip{}, RNode{119965, 119965, RTip{}, RTip{}}}, RNode{119971, 119972, RTip{}, RNode{119975, 119976, RTip{}, RTip{}}}}

def t33_1577() -> RT:
  RNode{120004, 120004, RNode{119994, 119994, RTip{}, RNode{119996, 119996, RTip{}, RTip{}}}, RNode{120070, 120070, RTip{}, RNode{120075, 120076, RTip{}, RTip{}}}}

def t33_1578() -> RT:
  RNode{120127, 120127, RNode{120093, 120093, RTip{}, RNode{120122, 120122, RTip{}, RTip{}}}, RNode{120133, 120133, RTip{}, RNode{120135, 120137, RTip{}, RTip{}}}}

def t33_1579() -> RT:
  RNode{120780, 120781, RNode{120486, 120487, RTip{}, RTip{}}, RNode{121484, 121498, RTip{}, RNode{121504, 121504, RTip{}, RTip{}}}}

def t33_1580() -> RT:
  RNode{122887, 122887, RNode{122655, 122660, RTip{}, RNode{122667, 122879, RTip{}, RTip{}}}, RNode{122905, 122906, RTip{}, RNode{122914, 122914, RTip{}, RTip{}}}}

def t33_1581() -> RT:
  RNode{123024, 123135, RNode{122923, 122927, RTip{}, RNode{122990, 123022, RTip{}, RTip{}}}, RNode{123181, 123183, RTip{}, RNode{123198, 123199, RTip{}, RTip{}}}}

def t33_1582() -> RT:
  RNode{123642, 123646, RNode{123216, 123535, RTip{}, RNode{123567, 123583, RTip{}, RTip{}}}, RNode{123648, 124111, RTip{}, RNode{124154, 124367, RTip{}, RTip{}}}}

def t33_1566() -> RT:
  RNode{119275, 119295, RNode{101641, 110575, RNode{93026, 93026, RNode{92863, 92863, t33_1567(), t33_1568()}, RNode{94088, 94094, t33_1569(), t33_1570()}}, RNode{113789, 113791, RNode{110899, 110927, t33_1571(), t33_1572()}, RNode{118574, 118575, t33_1573(), t33_1574()}}}, RNode{120145, 120145, RNode{119981, 119981, RNode{119673, 119807, t33_1575(), t33_1576()}, RNode{120085, 120085, t33_1577(), t33_1578()}}, RNode{122917, 122917, RNode{121520, 122623, t33_1579(), t33_1580()}, RNode{123210, 123213, t33_1581(), t33_1582()}}}}

def t33_1584() -> RT:
  RNode{124903, 124903, RNode{124416, 124895, RTip{}, RTip{}}, RNode{124908, 124908, RTip{}, RNode{124911, 124911, RTip{}, RTip{}}}}

def t33_1585() -> RT:
  RNode{125260, 125263, RNode{125125, 125126, RTip{}, RNode{125143, 125183, RTip{}, RTip{}}}, RNode{125274, 125277, RTip{}, RNode{125280, 126064, RTip{}, RTip{}}}}

def t33_1586() -> RT:
  RNode{126496, 126496, RNode{126270, 126463, RTip{}, RNode{126468, 126468, RTip{}, RTip{}}}, RNode{126499, 126499, RTip{}, RNode{126501, 126502, RTip{}, RTip{}}}}

def t33_1587() -> RT:
  RNode{126522, 126522, RNode{126515, 126515, RTip{}, RNode{126520, 126520, RTip{}, RTip{}}}, RNode{126524, 126529, RTip{}, RNode{126531, 126534, RTip{}, RTip{}}}}

def t33_1588() -> RT:
  RNode{126540, 126540, RNode{126538, 126538, RTip{}, RTip{}}, RNode{126544, 126544, RTip{}, RNode{126547, 126547, RTip{}, RTip{}}}}

def t33_1589() -> RT:
  RNode{126556, 126556, RNode{126552, 126552, RTip{}, RNode{126554, 126554, RTip{}, RTip{}}}, RNode{126558, 126558, RTip{}, RNode{126560, 126560, RTip{}, RTip{}}}}

def t33_1590() -> RT:
  RNode{126579, 126579, RNode{126565, 126566, RTip{}, RNode{126571, 126571, RTip{}, RTip{}}}, RNode{126584, 126584, RTip{}, RNode{126589, 126589, RTip{}, RTip{}}}}

def t33_1591() -> RT:
  RNode{126628, 126628, RNode{126602, 126602, RTip{}, RNode{126620, 126624, RTip{}, RTip{}}}, RNode{126634, 126634, RTip{}, RNode{126652, 126703, RTip{}, RTip{}}}}

def t33_1592() -> RT:
  RNode{127124, 127135, RNode{127020, 127023, RTip{}, RTip{}}, RNode{127151, 127152, RTip{}, RNode{127168, 127168, RTip{}, RTip{}}}}

def t33_1593() -> RT:
  RNode{127491, 127503, RNode{127222, 127231, RTip{}, RNode{127406, 127461, RTip{}, RTip{}}}, RNode{127548, 127551, RTip{}, RNode{127561, 127567, RTip{}, RTip{}}}}

def t33_1594() -> RT:
  RNode{128749, 128751, RNode{127590, 127743, RTip{}, RNode{128728, 128731, RTip{}, RTip{}}}, RNode{128765, 128767, RTip{}, RNode{128887, 128890, RTip{}, RTip{}}}}

def t33_1595() -> RT:
  RNode{129036, 129039, RNode{129004, 129007, RTip{}, RNode{129009, 129023, RTip{}, RTip{}}}, RNode{129096, 129103, RTip{}, RNode{129114, 129119, RTip{}, RTip{}}}}

def t33_1596() -> RT:
  RNode{129218, 129279, RNode{129198, 129199, RTip{}, RNode{129212, 129215, RTip{}, RTip{}}}, RNode{129620, 129631, RTip{}, RNode{129646, 129647, RTip{}, RTip{}}}}

def t33_1597() -> RT:
  RNode{129757, 129758, RNode{129674, 129678, RTip{}, RNode{129735, 129741, RTip{}, RTip{}}}, RNode{129770, 129775, RTip{}, RNode{129785, 129791, RTip{}, RTip{}}}}

def t33_1598() -> RT:
  RNode{177978, 177983, RNode{130042, 131071, RTip{}, RNode{173792, 173823, RTip{}, RTip{}}}, RNode{178206, 178207, RTip{}, RNode{183970, 183983, RTip{}, RTip{}}}}

def t33_1599() -> RT:
  RNode{201547, 201551, RNode{192094, 194559, RTip{}, RNode{195102, 196607, RTip{}, RTip{}}}, RNode{205744, 917759, RTip{}, RNode{918000, 1114111, RTip{}, RTip{}}}}

def t33_1583() -> RT:
  RNode{126706, 126975, RNode{126536, 126536, RNode{126133, 126208, RNode{124927, 124927, t33_1584(), t33_1585()}, RNode{126504, 126504, t33_1586(), t33_1587()}}, RNode{126563, 126563, RNode{126549, 126550, t33_1588(), t33_1589()}, RNode{126591, 126591, t33_1590(), t33_1591()}}}, RNode{129160, 129167, RNode{127570, 127583, RNode{127184, 127184, t33_1592(), t33_1593()}, RNode{128986, 128991, t33_1594(), t33_1595()}}, RNode{129939, 129939, RNode{129661, 129663, t33_1596(), t33_1597()}, RNode{191457, 191471, t33_1598(), t33_1599()}}}}

def t33() -> RT:
  RNode{66730, 66735, RNode{4955, 4956, RNode{2973, 2973, t33_1464(), t33_1481()}, RNode{12246, 12271, t33_1498(), t33_1515()}}, RNode{83527, 90367, RNode{70417, 70418, t33_1532(), t33_1549()}, RNode{124411, 124414, t33_1566(), t33_1583()}}}

def up_33(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t33(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t33(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t33(), True{}, RTip{}, RTip{}}

# \p{Cc}: 2 ranges
def t34() -> RT:
  RNode{0, 31, RTip{}, RNode{127, 159, RTip{}, RTip{}}}

def up_34(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t34(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t34(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t34(), True{}, RTip{}, RTip{}}

# \p{Cf}: 21 ranges
def t35_1600() -> RT:
  RNode{173, 173, RTip{}, RTip{}}

def t35_1601() -> RT:
  RNode{1564, 1564, RTip{}, RNode{1757, 1757, RTip{}, RTip{}}}

def t35_1602() -> RT:
  RNode{2192, 2193, RTip{}, RNode{2274, 2274, RTip{}, RTip{}}}

def t35_1603() -> RT:
  RNode{8203, 8207, RTip{}, RNode{8234, 8238, RTip{}, RTip{}}}

def t35_1604() -> RT:
  RNode{8294, 8303, RTip{}, RTip{}}

def t35_1605() -> RT:
  RNode{65529, 65531, RTip{}, RNode{69821, 69821, RTip{}, RTip{}}}

def t35_1606() -> RT:
  RNode{78896, 78911, RTip{}, RNode{113824, 113827, RTip{}, RTip{}}}

def t35_1607() -> RT:
  RNode{917505, 917505, RTip{}, RNode{917536, 917631, RTip{}, RTip{}}}

def t35() -> RT:
  RNode{8288, 8292, RNode{1807, 1807, RNode{1536, 1541, t35_1600(), t35_1601()}, RNode{6158, 6158, t35_1602(), t35_1603()}}, RNode{69837, 69837, RNode{65279, 65279, t35_1604(), t35_1605()}, RNode{119155, 119162, t35_1606(), t35_1607()}}}

def up_35(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t35(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t35(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t35(), True{}, RTip{}, RTip{}}

# \p{Co}: 3 ranges
def t36() -> RT:
  RNode{983040, 1048573, RNode{57344, 63743, RTip{}, RTip{}}, RNode{1048576, 1114109, RTip{}, RTip{}}}

def up_36(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t36(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t36(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t36(), True{}, RTip{}, RTip{}}

# \p{Cn}: 731 ranges
def t37_1609() -> RT:
  RNode{896, 899, RNode{888, 889, RTip{}, RTip{}}, RNode{907, 907, RTip{}, RNode{909, 909, RTip{}, RTip{}}}}

def t37_1610() -> RT:
  RNode{1419, 1420, RNode{1328, 1328, RTip{}, RNode{1367, 1368, RTip{}, RTip{}}}, RNode{1424, 1424, RTip{}, RNode{1480, 1487, RTip{}, RTip{}}}}

def t37_1611() -> RT:
  RNode{1806, 1806, RNode{1525, 1535, RTip{}, RTip{}}, RNode{1867, 1868, RTip{}, RNode{1970, 1983, RTip{}, RTip{}}}}

def t37_1612() -> RT:
  RNode{2140, 2141, RNode{2094, 2095, RTip{}, RNode{2111, 2111, RTip{}, RTip{}}}, RNode{2143, 2143, RTip{}, RNode{2155, 2159, RTip{}, RTip{}}}}

def t37_1613() -> RT:
  RNode{2436, 2436, RNode{2194, 2198, RTip{}, RTip{}}, RNode{2445, 2446, RTip{}, RNode{2449, 2450, RTip{}, RTip{}}}}

def t37_1614() -> RT:
  RNode{2490, 2491, RNode{2481, 2481, RTip{}, RNode{2483, 2485, RTip{}, RTip{}}}, RNode{2501, 2502, RTip{}, RNode{2505, 2506, RTip{}, RTip{}}}}

def t37_1615() -> RT:
  RNode{2532, 2533, RNode{2520, 2523, RTip{}, RNode{2526, 2526, RTip{}, RTip{}}}, RNode{2559, 2560, RTip{}, RNode{2564, 2564, RTip{}, RTip{}}}}

def t37_1616() -> RT:
  RNode{2609, 2609, RNode{2577, 2578, RTip{}, RNode{2601, 2601, RTip{}, RTip{}}}, RNode{2612, 2612, RTip{}, RNode{2615, 2615, RTip{}, RTip{}}}}

def t37_1617() -> RT:
  RNode{2627, 2630, RNode{2621, 2621, RTip{}, RTip{}}, RNode{2633, 2634, RTip{}, RNode{2638, 2640, RTip{}, RTip{}}}}

def t37_1618() -> RT:
  RNode{2679, 2688, RNode{2653, 2653, RTip{}, RNode{2655, 2661, RTip{}, RTip{}}}, RNode{2692, 2692, RTip{}, RNode{2702, 2702, RTip{}, RTip{}}}}

def t37_1619() -> RT:
  RNode{2740, 2740, RNode{2729, 2729, RTip{}, RNode{2737, 2737, RTip{}, RTip{}}}, RNode{2746, 2747, RTip{}, RNode{2758, 2758, RTip{}, RTip{}}}}

def t37_1620() -> RT:
  RNode{2788, 2789, RNode{2766, 2767, RTip{}, RNode{2769, 2783, RTip{}, RTip{}}}, RNode{2802, 2808, RTip{}, RNode{2816, 2816, RTip{}, RTip{}}}}

def t37_1621() -> RT:
  RNode{2833, 2834, RNode{2829, 2830, RTip{}, RTip{}}, RNode{2857, 2857, RTip{}, RNode{2865, 2865, RTip{}, RTip{}}}}

def t37_1622() -> RT:
  RNode{2889, 2890, RNode{2874, 2875, RTip{}, RNode{2885, 2886, RTip{}, RTip{}}}, RNode{2894, 2900, RTip{}, RNode{2904, 2907, RTip{}, RTip{}}}}

def t37_1623() -> RT:
  RNode{2948, 2948, RNode{2916, 2917, RTip{}, RNode{2936, 2945, RTip{}, RTip{}}}, RNode{2955, 2957, RTip{}, RNode{2961, 2961, RTip{}, RTip{}}}}

def t37_1624() -> RT:
  RNode{2976, 2978, RNode{2971, 2971, RTip{}, RNode{2973, 2973, RTip{}, RTip{}}}, RNode{2981, 2983, RTip{}, RNode{2987, 2989, RTip{}, RTip{}}}}

def t37_1608() -> RT:
  RNode{2618, 2619, RNode{2191, 2191, RNode{1515, 1518, RNode{930, 930, t37_1609(), t37_1610()}, RNode{2043, 2044, t37_1611(), t37_1612()}}, RNode{2511, 2518, RNode{2473, 2473, t37_1613(), t37_1614()}, RNode{2571, 2574, t37_1615(), t37_1616()}}}, RNode{2820, 2820, RNode{2706, 2706, RNode{2642, 2648, t37_1617(), t37_1618()}, RNode{2762, 2762, t37_1619(), t37_1620()}}, RNode{2910, 2910, RNode{2868, 2868, t37_1621(), t37_1622()}, RNode{2966, 2968, t37_1623(), t37_1624()}}}}

def t37_1626() -> RT:
  RNode{3017, 3017, RNode{3011, 3013, RTip{}, RTip{}}, RNode{3022, 3023, RTip{}, RNode{3025, 3030, RTip{}, RTip{}}}}

def t37_1627() -> RT:
  RNode{3089, 3089, RNode{3067, 3071, RTip{}, RNode{3085, 3085, RTip{}, RTip{}}}, RNode{3113, 3113, RTip{}, RNode{3130, 3131, RTip{}, RTip{}}}}

def t37_1628() -> RT:
  RNode{3159, 3159, RNode{3145, 3145, RTip{}, RNode{3150, 3156, RTip{}, RTip{}}}, RNode{3163, 3164, RTip{}, RNode{3166, 3167, RTip{}, RTip{}}}}

def t37_1629() -> RT:
  RNode{3217, 3217, RNode{3184, 3190, RTip{}, RNode{3213, 3213, RTip{}, RTip{}}}, RNode{3241, 3241, RTip{}, RNode{3252, 3252, RTip{}, RTip{}}}}

def t37_1630() -> RT:
  RNode{3273, 3273, RNode{3269, 3269, RTip{}, RTip{}}, RNode{3278, 3284, RTip{}, RNode{3287, 3292, RTip{}, RTip{}}}}

def t37_1631() -> RT:
  RNode{3316, 3327, RNode{3300, 3301, RTip{}, RNode{3312, 3312, RTip{}, RTip{}}}, RNode{3341, 3341, RTip{}, RNode{3345, 3345, RTip{}, RTip{}}}}

def t37_1632() -> RT:
  RNode{3428, 3429, RNode{3401, 3401, RTip{}, RNode{3408, 3411, RTip{}, RTip{}}}, RNode{3456, 3456, RTip{}, RNode{3460, 3460, RTip{}, RTip{}}}}

def t37_1633() -> RT:
  RNode{3518, 3519, RNode{3506, 3506, RTip{}, RNode{3516, 3516, RTip{}, RTip{}}}, RNode{3527, 3529, RTip{}, RNode{3531, 3534, RTip{}, RTip{}}}}

def t37_1634() -> RT:
  RNode{3552, 3557, RNode{3543, 3543, RTip{}, RTip{}}, RNode{3568, 3569, RTip{}, RNode{3573, 3584, RTip{}, RTip{}}}}

def t37_1635() -> RT:
  RNode{3717, 3717, RNode{3676, 3712, RTip{}, RNode{3715, 3715, RTip{}, RTip{}}}, RNode{3723, 3723, RTip{}, RNode{3748, 3748, RTip{}, RTip{}}}}

def t37_1636() -> RT:
  RNode{3783, 3783, RNode{3774, 3775, RTip{}, RNode{3781, 3781, RTip{}, RTip{}}}, RNode{3791, 3791, RTip{}, RNode{3802, 3803, RTip{}, RTip{}}}}

def t37_1637() -> RT:
  RNode{3992, 3992, RNode{3912, 3912, RTip{}, RNode{3949, 3952, RTip{}, RTip{}}}, RNode{4029, 4029, RTip{}, RNode{4045, 4045, RTip{}, RTip{}}}}

def t37_1638() -> RT:
  RNode{4296, 4300, RNode{4294, 4294, RTip{}, RTip{}}, RNode{4302, 4303, RTip{}, RNode{4681, 4681, RTip{}, RTip{}}}}

def t37_1639() -> RT:
  RNode{4702, 4703, RNode{4695, 4695, RTip{}, RNode{4697, 4697, RTip{}, RTip{}}}, RNode{4745, 4745, RTip{}, RNode{4750, 4751, RTip{}, RTip{}}}}

def t37_1640() -> RT:
  RNode{4801, 4801, RNode{4790, 4791, RTip{}, RNode{4799, 4799, RTip{}, RTip{}}}, RNode{4806, 4807, RTip{}, RNode{4823, 4823, RTip{}, RTip{}}}}

def t37_1641() -> RT:
  RNode{4989, 4991, RNode{4886, 4887, RTip{}, RNode{4955, 4956, RTip{}, RTip{}}}, RNode{5018, 5023, RTip{}, RNode{5110, 5111, RTip{}, RTip{}}}}

def t37_1625() -> RT:
  RNode{3541, 3541, RNode{3258, 3259, RNode{3141, 3141, RNode{3032, 3045, t37_1626(), t37_1627()}, RNode{3172, 3173, t37_1628(), t37_1629()}}, RNode{3397, 3397, RNode{3295, 3295, t37_1630(), t37_1631()}, RNode{3479, 3481, t37_1632(), t37_1633()}}}, RNode{4059, 4095, RNode{3750, 3750, RNode{3643, 3646, t37_1634(), t37_1635()}, RNode{3808, 3839, t37_1636(), t37_1637()}}, RNode{4785, 4785, RNode{4686, 4687, t37_1638(), t37_1639()}, RNode{4881, 4881, t37_1640(), t37_1641()}}}}

def t37_1643() -> RT:
  RNode{5881, 5887, RNode{5789, 5791, RTip{}, RTip{}}, RNode{5910, 5918, RTip{}, RNode{5943, 5951, RTip{}, RTip{}}}}

def t37_1644() -> RT:
  RNode{6004, 6015, RNode{5997, 5997, RTip{}, RNode{6001, 6001, RTip{}, RTip{}}}, RNode{6110, 6111, RTip{}, RNode{6122, 6127, RTip{}, RTip{}}}}

def t37_1645() -> RT:
  RNode{6265, 6271, RNode{6170, 6175, RTip{}, RTip{}}, RNode{6315, 6319, RTip{}, RNode{6390, 6399, RTip{}, RTip{}}}}

def t37_1646() -> RT:
  RNode{6465, 6467, RNode{6444, 6447, RTip{}, RNode{6460, 6463, RTip{}, RTip{}}}, RNode{6510, 6511, RTip{}, RNode{6517, 6527, RTip{}, RTip{}}}}

def t37_1647() -> RT:
  RNode{6619, 6621, RNode{6602, 6607, RTip{}, RTip{}}, RNode{6684, 6685, RTip{}, RNode{6751, 6751, RTip{}, RTip{}}}}

def t37_1648() -> RT:
  RNode{6830, 6831, RNode{6794, 6799, RTip{}, RNode{6810, 6815, RTip{}, RTip{}}}, RNode{6863, 6911, RTip{}, RNode{6989, 6989, RTip{}, RTip{}}}}

def t37_1649() -> RT:
  RNode{7307, 7311, RNode{7224, 7226, RTip{}, RNode{7242, 7244, RTip{}, RTip{}}}, RNode{7355, 7356, RTip{}, RNode{7368, 7375, RTip{}, RTip{}}}}

def t37_1650() -> RT:
  RNode{8006, 8007, RNode{7958, 7959, RTip{}, RNode{7966, 7967, RTip{}, RTip{}}}, RNode{8014, 8015, RTip{}, RNode{8024, 8024, RTip{}, RTip{}}}}

def t37_1651() -> RT:
  RNode{8030, 8030, RNode{8028, 8028, RTip{}, RTip{}}, RNode{8062, 8063, RTip{}, RNode{8117, 8117, RTip{}, RTip{}}}}

def t37_1652() -> RT:
  RNode{8176, 8177, RNode{8148, 8149, RTip{}, RNode{8156, 8156, RTip{}, RTip{}}}, RNode{8181, 8181, RTip{}, RNode{8191, 8191, RTip{}, RTip{}}}}

def t37_1653() -> RT:
  RNode{8349, 8351, RNode{8306, 8307, RTip{}, RNode{8335, 8335, RTip{}, RTip{}}}, RNode{8385, 8399, RTip{}, RNode{8433, 8447, RTip{}, RTip{}}}}

def t37_1654() -> RT:
  RNode{11124, 11125, RNode{9258, 9279, RTip{}, RNode{9291, 9311, RTip{}, RTip{}}}, RNode{11158, 11158, RTip{}, RNode{11508, 11512, RTip{}, RTip{}}}}

def t37_1655() -> RT:
  RNode{11566, 11567, RNode{11560, 11564, RTip{}, RTip{}}, RNode{11624, 11630, RTip{}, RNode{11633, 11646, RTip{}, RTip{}}}}

def t37_1656() -> RT:
  RNode{11703, 11703, RNode{11687, 11687, RTip{}, RNode{11695, 11695, RTip{}, RTip{}}}, RNode{11711, 11711, RTip{}, RNode{11719, 11719, RTip{}, RTip{}}}}

def t37_1657() -> RT:
  RNode{11870, 11903, RNode{11735, 11735, RTip{}, RNode{11743, 11743, RTip{}, RTip{}}}, RNode{11930, 11930, RTip{}, RNode{12020, 12031, RTip{}, RTip{}}}}

def t37_1658() -> RT:
  RNode{12544, 12548, RNode{12352, 12352, RTip{}, RNode{12439, 12440, RTip{}, RTip{}}}, RNode{12592, 12592, RTip{}, RNode{12687, 12687, RTip{}, RTip{}}}}

def t37_1642() -> RT:
  RNode{8026, 8026, RNode{6572, 6575, RNode{6138, 6143, RNode{5972, 5983, t37_1643(), t37_1644()}, RNode{6431, 6431, t37_1645(), t37_1646()}}, RNode{7156, 7163, RNode{6781, 6782, t37_1647(), t37_1648()}, RNode{7419, 7423, t37_1649(), t37_1650()}}}, RNode{11558, 11558, RNode{8293, 8293, RNode{8133, 8133, t37_1651(), t37_1652()}, RNode{8588, 8591, t37_1653(), t37_1654()}}, RNode{11727, 11727, RNode{11671, 11679, t37_1655(), t37_1656()}, RNode{12246, 12271, t37_1657(), t37_1658()}}}}

def t37_1660() -> RT:
  RNode{42125, 42127, RNode{12831, 12831, RTip{}, RTip{}}, RNode{42183, 42191, RTip{}, RNode{42540, 42559, RTip{}, RTip{}}}}

def t37_1661() -> RT:
  RNode{42964, 42964, RNode{42958, 42959, RTip{}, RNode{42962, 42962, RTip{}, RTip{}}}, RNode{42973, 42993, RTip{}, RNode{43053, 43055, RTip{}, RTip{}}}}

def t37_1662() -> RT:
  RNode{43226, 43231, RNode{43128, 43135, RTip{}, RNode{43206, 43213, RTip{}, RTip{}}}, RNode{43348, 43358, RTip{}, RNode{43389, 43391, RTip{}, RTip{}}}}

def t37_1663() -> RT:
  RNode{43575, 43583, RNode{43482, 43485, RTip{}, RNode{43519, 43519, RTip{}, RTip{}}}, RNode{43598, 43599, RTip{}, RNode{43610, 43611, RTip{}, RTip{}}}}

def t37_1664() -> RT:
  RNode{43783, 43784, RNode{43767, 43776, RTip{}, RTip{}}, RNode{43791, 43792, RTip{}, RNode{43799, 43807, RTip{}, RTip{}}}}

def t37_1665() -> RT:
  RNode{44014, 44015, RNode{43823, 43823, RTip{}, RNode{43884, 43887, RTip{}, RTip{}}}, RNode{44026, 44031, RTip{}, RNode{55204, 55215, RTip{}, RTip{}}}}

def t37_1666() -> RT:
  RNode{64218, 64255, RNode{55292, 55295, RTip{}, RNode{64110, 64111, RTip{}, RTip{}}}, RNode{64263, 64274, RTip{}, RNode{64280, 64284, RTip{}, RTip{}}}}

def t37_1667() -> RT:
  RNode{64322, 64322, RNode{64317, 64317, RTip{}, RNode{64319, 64319, RTip{}, RTip{}}}, RNode{64325, 64325, RTip{}, RNode{64451, 64466, RTip{}, RTip{}}}}

def t37_1668() -> RT:
  RNode{64976, 65007, RNode{64968, 64974, RTip{}, RTip{}}, RNode{65050, 65055, RTip{}, RNode{65107, 65107, RTip{}, RTip{}}}}

def t37_1669() -> RT:
  RNode{65277, 65278, RNode{65132, 65135, RTip{}, RNode{65141, 65141, RTip{}, RTip{}}}, RNode{65280, 65280, RTip{}, RNode{65471, 65473, RTip{}, RTip{}}}}

def t37_1670() -> RT:
  RNode{65501, 65503, RNode{65488, 65489, RTip{}, RNode{65496, 65497, RTip{}, RTip{}}}, RNode{65511, 65511, RTip{}, RNode{65519, 65528, RTip{}, RTip{}}}}

def t37_1671() -> RT:
  RNode{65595, 65595, RNode{65548, 65548, RTip{}, RNode{65575, 65575, RTip{}, RTip{}}}, RNode{65598, 65598, RTip{}, RNode{65614, 65615, RTip{}, RTip{}}}}

def t37_1672() -> RT:
  RNode{65795, 65798, RNode{65787, 65791, RTip{}, RTip{}}, RNode{65844, 65846, RTip{}, RNode{65935, 65935, RTip{}, RTip{}}}}

def t37_1673() -> RT:
  RNode{66205, 66207, RNode{65953, 65999, RTip{}, RNode{66046, 66175, RTip{}, RTip{}}}, RNode{66257, 66271, RTip{}, RNode{66300, 66303, RTip{}, RTip{}}}}

def t37_1674() -> RT:
  RNode{66462, 66462, RNode{66379, 66383, RTip{}, RNode{66427, 66431, RTip{}, RTip{}}}, RNode{66500, 66503, RTip{}, RNode{66518, 66559, RTip{}, RTip{}}}}

def t37_1675() -> RT:
  RNode{66812, 66815, RNode{66730, 66735, RTip{}, RNode{66772, 66775, RTip{}, RTip{}}}, RNode{66856, 66863, RTip{}, RNode{66916, 66926, RTip{}, RTip{}}}}

def t37_1659() -> RT:
  RNode{64912, 64913, RNode{43715, 43738, RNode{43066, 43071, RNode{42744, 42751, t37_1660(), t37_1661()}, RNode{43470, 43470, t37_1662(), t37_1663()}}, RNode{55239, 55242, RNode{43815, 43815, t37_1664(), t37_1665()}, RNode{64311, 64311, t37_1666(), t37_1667()}}}, RNode{65630, 65663, RNode{65480, 65481, RNode{65127, 65127, t37_1668(), t37_1669()}, RNode{65534, 65535, t37_1670(), t37_1671()}}, RNode{66340, 66348, RNode{65949, 65951, t37_1672(), t37_1673()}, RNode{66718, 66719, t37_1674(), t37_1675()}}}}

def t37_1677() -> RT:
  RNode{66963, 66963, RNode{66955, 66955, RTip{}, RTip{}}, RNode{66966, 66966, RTip{}, RNode{66978, 66978, RTip{}, RTip{}}}}

def t37_1678() -> RT:
  RNode{67060, 67071, RNode{67002, 67002, RTip{}, RNode{67005, 67007, RTip{}, RTip{}}}, RNode{67383, 67391, RTip{}, RNode{67414, 67423, RTip{}, RTip{}}}}

def t37_1679() -> RT:
  RNode{67505, 67505, RNode{67462, 67462, RTip{}, RTip{}}, RNode{67515, 67583, RTip{}, RNode{67590, 67591, RTip{}, RTip{}}}}

def t37_1680() -> RT:
  RNode{67645, 67646, RNode{67638, 67638, RTip{}, RNode{67641, 67643, RTip{}, RTip{}}}, RNode{67670, 67670, RTip{}, RNode{67743, 67750, RTip{}, RTip{}}}}

def t37_1681() -> RT:
  RNode{67830, 67834, RNode{67827, 67827, RTip{}, RTip{}}, RNode{67868, 67870, RTip{}, RNode{67898, 67902, RTip{}, RTip{}}}}

def t37_1682() -> RT:
  RNode{68100, 68100, RNode{68024, 68027, RTip{}, RNode{68048, 68049, RTip{}, RTip{}}}, RNode{68103, 68107, RTip{}, RNode{68116, 68116, RTip{}, RTip{}}}}

def t37_1683() -> RT:
  RNode{68169, 68175, RNode{68150, 68151, RTip{}, RNode{68155, 68158, RTip{}, RTip{}}}, RNode{68185, 68191, RTip{}, RNode{68256, 68287, RTip{}, RTip{}}}}

def t37_1684() -> RT:
  RNode{68438, 68439, RNode{68343, 68351, RTip{}, RNode{68406, 68408, RTip{}, RTip{}}}, RNode{68467, 68471, RTip{}, RNode{68498, 68504, RTip{}, RTip{}}}}

def t37_1685() -> RT:
  RNode{68681, 68735, RNode{68528, 68607, RTip{}, RTip{}}, RNode{68787, 68799, RTip{}, RNode{68851, 68857, RTip{}, RTip{}}}}

def t37_1686() -> RT:
  RNode{68998, 69005, RNode{68922, 68927, RTip{}, RNode{68966, 68968, RTip{}, RTip{}}}, RNode{69008, 69215, RTip{}, RNode{69247, 69247, RTip{}, RTip{}}}}

def t37_1687() -> RT:
  RNode{69317, 69371, RNode{69294, 69295, RTip{}, RNode{69298, 69313, RTip{}, RTip{}}}, RNode{69416, 69423, RTip{}, RNode{69466, 69487, RTip{}, RTip{}}}}

def t37_1688() -> RT:
  RNode{69710, 69713, RNode{69580, 69599, RTip{}, RNode{69623, 69631, RTip{}, RTip{}}}, RNode{69750, 69758, RTip{}, RNode{69827, 69836, RTip{}, RTip{}}}}

def t37_1689() -> RT:
  RNode{69882, 69887, RNode{69865, 69871, RTip{}, RTip{}}, RNode{69941, 69941, RTip{}, RNode{69960, 69967, RTip{}, RTip{}}}}

def t37_1690() -> RT:
  RNode{70162, 70162, RNode{70112, 70112, RTip{}, RNode{70133, 70143, RTip{}, RTip{}}}, RNode{70210, 70271, RTip{}, RNode{70279, 70279, RTip{}, RTip{}}}}

def t37_1691() -> RT:
  RNode{70314, 70319, RNode{70286, 70286, RTip{}, RNode{70302, 70302, RTip{}, RTip{}}}, RNode{70379, 70383, RTip{}, RNode{70394, 70399, RTip{}, RTip{}}}}

def t37_1692() -> RT:
  RNode{70441, 70441, RNode{70413, 70414, RTip{}, RNode{70417, 70418, RTip{}, RTip{}}}, RNode{70449, 70449, RTip{}, RNode{70452, 70452, RTip{}, RTip{}}}}

def t37_1676() -> RT:
  RNode{68509, 68520, RNode{67760, 67807, RNode{67432, 67455, RNode{66994, 66994, t37_1677(), t37_1678()}, RNode{67593, 67593, t37_1679(), t37_1680()}}, RNode{68120, 68120, RNode{67904, 67967, t37_1681(), t37_1682()}, RNode{68327, 68330, t37_1683(), t37_1684()}}}, RNode{69838, 69839, RNode{69290, 69290, RNode{68904, 68911, t37_1685(), t37_1686()}, RNode{69514, 69551, t37_1687(), t37_1688()}}, RNode{70281, 70281, RNode{70007, 70015, t37_1689(), t37_1690()}, RNode{70404, 70404, t37_1691(), t37_1692()}}}}

def t37_1694() -> RT:
  RNode{70473, 70474, RNode{70469, 70470, RTip{}, RTip{}}, RNode{70478, 70479, RTip{}, RNode{70481, 70486, RTip{}, RTip{}}}}

def t37_1695() -> RT:
  RNode{70517, 70527, RNode{70500, 70501, RTip{}, RNode{70509, 70511, RTip{}, RTip{}}}, RNode{70538, 70538, RTip{}, RNode{70540, 70541, RTip{}, RTip{}}}}

def t37_1696() -> RT:
  RNode{70595, 70596, RNode{70582, 70582, RTip{}, RNode{70593, 70593, RTip{}, RTip{}}}, RNode{70598, 70598, RTip{}, RNode{70603, 70603, RTip{}, RTip{}}}}

def t37_1697() -> RT:
  RNode{70748, 70748, RNode{70617, 70624, RTip{}, RNode{70627, 70655, RTip{}, RTip{}}}, RNode{70754, 70783, RTip{}, RNode{70856, 70863, RTip{}, RTip{}}}}

def t37_1698() -> RT:
  RNode{71134, 71167, RNode{71094, 71095, RTip{}, RTip{}}, RNode{71237, 71247, RTip{}, RNode{71258, 71263, RTip{}, RTip{}}}}

def t37_1699() -> RT:
  RNode{71396, 71423, RNode{71354, 71359, RTip{}, RNode{71370, 71375, RTip{}, RTip{}}}, RNode{71451, 71452, RTip{}, RNode{71468, 71471, RTip{}, RTip{}}}}

def t37_1700() -> RT:
  RNode{71943, 71944, RNode{71740, 71839, RTip{}, RNode{71923, 71934, RTip{}, RTip{}}}, RNode{71946, 71947, RTip{}, RNode{71956, 71956, RTip{}, RTip{}}}}

def t37_1701() -> RT:
  RNode{72007, 72015, RNode{71990, 71990, RTip{}, RNode{71993, 71994, RTip{}, RTip{}}}, RNode{72026, 72095, RTip{}, RNode{72104, 72105, RTip{}, RTip{}}}}

def t37_1702() -> RT:
  RNode{72264, 72271, RNode{72165, 72191, RTip{}, RTip{}}, RNode{72355, 72367, RTip{}, RNode{72441, 72447, RTip{}, RTip{}}}}

def t37_1703() -> RT:
  RNode{72713, 72713, RNode{72674, 72687, RTip{}, RNode{72698, 72703, RTip{}, RTip{}}}, RNode{72759, 72759, RTip{}, RNode{72774, 72783, RTip{}, RTip{}}}}

def t37_1704() -> RT:
  RNode{72887, 72959, RNode{72848, 72849, RTip{}, RNode{72872, 72872, RTip{}, RTip{}}}, RNode{72967, 72967, RTip{}, RNode{72970, 72970, RTip{}, RTip{}}}}

def t37_1705() -> RT:
  RNode{73032, 73039, RNode{73019, 73019, RTip{}, RNode{73022, 73022, RTip{}, RTip{}}}, RNode{73050, 73055, RTip{}, RNode{73062, 73062, RTip{}, RTip{}}}}

def t37_1706() -> RT:
  RNode{73106, 73106, RNode{73103, 73103, RTip{}, RTip{}}, RNode{73113, 73119, RTip{}, RNode{73130, 73439, RTip{}, RTip{}}}}

def t37_1707() -> RT:
  RNode{73563, 73647, RNode{73489, 73489, RTip{}, RNode{73531, 73533, RTip{}, RTip{}}}, RNode{73649, 73663, RTip{}, RNode{73714, 73726, RTip{}, RTip{}}}}

def t37_1708() -> RT:
  RNode{75076, 77711, RNode{74863, 74863, RTip{}, RNode{74869, 74879, RTip{}, RTip{}}}, RNode{77811, 77823, RTip{}, RNode{78934, 78943, RTip{}, RTip{}}}}

def t37_1709() -> RT:
  RNode{92729, 92735, RNode{83527, 90367, RTip{}, RNode{90426, 92159, RTip{}, RTip{}}}, RNode{92767, 92767, RTip{}, RNode{92778, 92781, RTip{}, RTip{}}}}

def t37_1693() -> RT:
  RNode{72152, 72153, RNode{70874, 71039, RNode{70543, 70543, RNode{70488, 70492, t37_1694(), t37_1695()}, RNode{70614, 70614, t37_1696(), t37_1697()}}, RNode{71495, 71679, RNode{71277, 71295, t37_1698(), t37_1699()}, RNode{71959, 71959, t37_1700(), t37_1701()}}}, RNode{73065, 73065, RNode{72813, 72815, RNode{72458, 72639, t37_1702(), t37_1703()}, RNode{73015, 73017, t37_1704(), t37_1705()}}, RNode{74650, 74751, RNode{73465, 73471, t37_1706(), t37_1707()}, RNode{82939, 82943, t37_1708(), t37_1709()}}}}

def t37_1711() -> RT:
  RNode{92910, 92911, RNode{92874, 92879, RTip{}, RTip{}}, RNode{92918, 92927, RTip{}, RNode{92998, 93007, RTip{}, RTip{}}}}

def t37_1712() -> RT:
  RNode{93072, 93503, RNode{93026, 93026, RTip{}, RNode{93048, 93052, RTip{}, RTip{}}}, RNode{93562, 93759, RTip{}, RNode{93851, 93951, RTip{}, RTip{}}}}

def t37_1713() -> RT:
  RNode{94112, 94175, RNode{94088, 94094, RTip{}, RTip{}}, RNode{94181, 94191, RTip{}, RNode{94194, 94207, RTip{}, RTip{}}}}

def t37_1714() -> RT:
  RNode{110580, 110580, RNode{101590, 101630, RTip{}, RNode{101641, 110575, RTip{}, RTip{}}}, RNode{110588, 110588, RTip{}, RNode{110591, 110591, RTip{}, RTip{}}}}

def t37_1715() -> RT:
  RNode{110931, 110932, RNode{110899, 110927, RTip{}, RTip{}}, RNode{110934, 110947, RTip{}, RNode{110952, 110959, RTip{}, RTip{}}}}

def t37_1716() -> RT:
  RNode{113801, 113807, RNode{113771, 113775, RTip{}, RNode{113789, 113791, RTip{}, RTip{}}}, RNode{113818, 113819, RTip{}, RNode{113828, 117759, RTip{}, RTip{}}}}

def t37_1717() -> RT:
  RNode{118599, 118607, RNode{118452, 118527, RTip{}, RNode{118574, 118575, RTip{}, RTip{}}}, RNode{118724, 118783, RTip{}, RNode{119030, 119039, RTip{}, RTip{}}}}

def t37_1718() -> RT:
  RNode{119508, 119519, RNode{119275, 119295, RTip{}, RNode{119366, 119487, RTip{}, RTip{}}}, RNode{119540, 119551, RTip{}, RNode{119639, 119647, RTip{}, RTip{}}}}

def t37_1719() -> RT:
  RNode{119965, 119965, RNode{119893, 119893, RTip{}, RTip{}}, RNode{119968, 119969, RTip{}, RNode{119971, 119972, RTip{}, RTip{}}}}

def t37_1720() -> RT:
  RNode{119996, 119996, RNode{119981, 119981, RTip{}, RNode{119994, 119994, RTip{}, RTip{}}}, RNode{120004, 120004, RTip{}, RNode{120070, 120070, RTip{}, RTip{}}}}

def t37_1721() -> RT:
  RNode{120122, 120122, RNode{120085, 120085, RTip{}, RNode{120093, 120093, RTip{}, RTip{}}}, RNode{120127, 120127, RTip{}, RNode{120133, 120133, RTip{}, RTip{}}}}

def t37_1722() -> RT:
  RNode{120780, 120781, RNode{120145, 120145, RTip{}, RNode{120486, 120487, RTip{}, RTip{}}}, RNode{121484, 121498, RTip{}, RNode{121504, 121504, RTip{}, RTip{}}}}

def t37_1723() -> RT:
  RNode{122667, 122879, RNode{122655, 122660, RTip{}, RTip{}}, RNode{122887, 122887, RTip{}, RNode{122905, 122906, RTip{}, RTip{}}}}

def t37_1724() -> RT:
  RNode{122990, 123022, RNode{122917, 122917, RTip{}, RNode{122923, 122927, RTip{}, RTip{}}}, RNode{123024, 123135, RTip{}, RNode{123181, 123183, RTip{}, RTip{}}}}

def t37_1725() -> RT:
  RNode{123567, 123583, RNode{123210, 123213, RTip{}, RNode{123216, 123535, RTip{}, RTip{}}}, RNode{123642, 123646, RTip{}, RNode{123648, 124111, RTip{}, RTip{}}}}

def t37_1726() -> RT:
  RNode{124903, 124903, RNode{124411, 124414, RTip{}, RNode{124416, 124895, RTip{}, RTip{}}}, RNode{124908, 124908, RTip{}, RNode{124911, 124911, RTip{}, RTip{}}}}

def t37_1710() -> RT:
  RNode{119673, 119807, RNode{110883, 110897, RNode{94027, 94030, RNode{93018, 93018, t37_1711(), t37_1712()}, RNode{100344, 100351, t37_1713(), t37_1714()}}, RNode{118010, 118015, RNode{111356, 113663, t37_1715(), t37_1716()}, RNode{119079, 119080, t37_1717(), t37_1718()}}}, RNode{121520, 122623, RNode{120075, 120076, RNode{119975, 119976, t37_1719(), t37_1720()}, RNode{120135, 120137, t37_1721(), t37_1722()}}, RNode{123198, 123199, RNode{122914, 122914, t37_1723(), t37_1724()}, RNode{124154, 124367, t37_1725(), t37_1726()}}}}

def t37_1728() -> RT:
  RNode{125143, 125183, RNode{125125, 125126, RTip{}, RTip{}}, RNode{125260, 125263, RTip{}, RNode{125274, 125277, RTip{}, RTip{}}}}

def t37_1729() -> RT:
  RNode{126468, 126468, RNode{126133, 126208, RTip{}, RNode{126270, 126463, RTip{}, RTip{}}}, RNode{126496, 126496, RTip{}, RNode{126499, 126499, RTip{}, RTip{}}}}

def t37_1730() -> RT:
  RNode{126520, 126520, RNode{126504, 126504, RTip{}, RNode{126515, 126515, RTip{}, RTip{}}}, RNode{126522, 126522, RTip{}, RNode{126524, 126529, RTip{}, RTip{}}}}

def t37_1731() -> RT:
  RNode{126540, 126540, RNode{126536, 126536, RTip{}, RNode{126538, 126538, RTip{}, RTip{}}}, RNode{126544, 126544, RTip{}, RNode{126547, 126547, RTip{}, RTip{}}}}

def t37_1732() -> RT:
  RNode{126554, 126554, RNode{126552, 126552, RTip{}, RTip{}}, RNode{126556, 126556, RTip{}, RNode{126558, 126558, RTip{}, RTip{}}}}

def t37_1733() -> RT:
  RNode{126571, 126571, RNode{126563, 126563, RTip{}, RNode{126565, 126566, RTip{}, RTip{}}}, RNode{126579, 126579, RTip{}, RNode{126584, 126584, RTip{}, RTip{}}}}

def t37_1734() -> RT:
  RNode{126620, 126624, RNode{126591, 126591, RTip{}, RNode{126602, 126602, RTip{}, RTip{}}}, RNode{126628, 126628, RTip{}, RNode{126634, 126634, RTip{}, RTip{}}}}

def t37_1735() -> RT:
  RNode{127124, 127135, RNode{126706, 126975, RTip{}, RNode{127020, 127023, RTip{}, RTip{}}}, RNode{127151, 127152, RTip{}, RNode{127168, 127168, RTip{}, RTip{}}}}

def t37_1736() -> RT:
  RNode{127406, 127461, RNode{127222, 127231, RTip{}, RTip{}}, RNode{127491, 127503, RTip{}, RNode{127548, 127551, RTip{}, RTip{}}}}

def t37_1737() -> RT:
  RNode{128728, 128731, RNode{127570, 127583, RTip{}, RNode{127590, 127743, RTip{}, RTip{}}}, RNode{128749, 128751, RTip{}, RNode{128765, 128767, RTip{}, RTip{}}}}

def t37_1738() -> RT:
  RNode{129009, 129023, RNode{128986, 128991, RTip{}, RNode{129004, 129007, RTip{}, RTip{}}}, RNode{129036, 129039, RTip{}, RNode{129096, 129103, RTip{}, RTip{}}}}

def t37_1739() -> RT:
  RNode{129212, 129215, RNode{129160, 129167, RTip{}, RNode{129198, 129199, RTip{}, RTip{}}}, RNode{129218, 129279, RTip{}, RNode{129620, 129631, RTip{}, RTip{}}}}

def t37_1740() -> RT:
  RNode{129674, 129678, RNode{129661, 129663, RTip{}, RTip{}}, RNode{129735, 129741, RTip{}, RNode{129757, 129758, RTip{}, RTip{}}}}

def t37_1741() -> RT:
  RNode{130042, 131071, RNode{129785, 129791, RTip{}, RNode{129939, 129939, RTip{}, RTip{}}}, RNode{173792, 173823, RTip{}, RNode{177978, 177983, RTip{}, RTip{}}}}

def t37_1742() -> RT:
  RNode{192094, 194559, RNode{183970, 183983, RTip{}, RNode{191457, 191471, RTip{}, RTip{}}}, RNode{195102, 196607, RTip{}, RNode{201547, 201551, RTip{}, RTip{}}}}

def t37_1743() -> RT:
  RNode{918000, 983039, RNode{917506, 917535, RTip{}, RNode{917632, 917759, RTip{}, RTip{}}}, RNode{1048574, 1048575, RTip{}, RNode{1114110, 1114111, RTip{}, RTip{}}}}

def t37_1727() -> RT:
  RNode{127184, 127184, RNode{126549, 126550, RNode{126501, 126502, RNode{125280, 126064, t37_1728(), t37_1729()}, RNode{126531, 126534, t37_1730(), t37_1731()}}, RNode{126589, 126589, RNode{126560, 126560, t37_1732(), t37_1733()}, RNode{126652, 126703, t37_1734(), t37_1735()}}}, RNode{129646, 129647, RNode{128887, 128890, RNode{127561, 127567, t37_1736(), t37_1737()}, RNode{129114, 129119, t37_1738(), t37_1739()}}, RNode{178206, 178207, RNode{129770, 129775, t37_1740(), t37_1741()}, RNode{205744, 917504, t37_1742(), t37_1743()}}}}

def t37() -> RT:
  RNode{66939, 66939, RNode{5118, 5119, RNode{3002, 3005, t37_1608(), t37_1625()}, RNode{12774, 12782, t37_1642(), t37_1659()}}, RNode{92863, 92863, RNode{70458, 70458, t37_1676(), t37_1693()}, RNode{124927, 124927, t37_1710(), t37_1727()}}}

def up_37(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t37(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t37(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t37(), True{}, RTip{}, RTip{}}

# \p{Cs}: 1 ranges
def t38() -> RT:
  RNode{55296, 57343, RTip{}, RTip{}}

def up_38(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t38(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t38(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t38(), True{}, RTip{}, RTip{}}

# \p{Any}: 1 ranges
def t39() -> RT:
  RNode{0, 1114111, RTip{}, RTip{}}

def up_39(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t39(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t39(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t39(), True{}, RTip{}, RTip{}}

# \p{ASCII}: 1 ranges
def t40() -> RT:
  RNode{0, 127, RTip{}, RTip{}}

def t40ia() -> RT:
  RNode{383, 383, RTip{}, RNode{8490, 8490, RTip{}, RTip{}}}

def t40na() -> RT:
  RNode{83, 83, RNode{75, 75, RTip{}, RTip{}}, RNode{107, 107, RTip{}, RNode{115, 115, RTip{}, RTip{}}}}

def up_40(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t40(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t40(), False{}, t40ia(), RTip{}}
        case True{}:
          UP{t40(), True{}, t40na(), RTip{}}

# \p{Assigned}: 731 ranges
def t41_1745() -> RT:
  RNode{890, 895, RNode{0, 887, RTip{}, RTip{}}, RNode{900, 906, RTip{}, RNode{908, 908, RTip{}, RTip{}}}}

def t41_1746() -> RT:
  RNode{1369, 1418, RNode{931, 1327, RTip{}, RNode{1329, 1366, RTip{}, RTip{}}}, RNode{1421, 1423, RTip{}, RNode{1425, 1479, RTip{}, RTip{}}}}

def t41_1747() -> RT:
  RNode{1536, 1805, RNode{1519, 1524, RTip{}, RTip{}}, RNode{1807, 1866, RTip{}, RNode{1869, 1969, RTip{}, RTip{}}}}

def t41_1748() -> RT:
  RNode{2112, 2139, RNode{2045, 2093, RTip{}, RNode{2096, 2110, RTip{}, RTip{}}}, RNode{2142, 2142, RTip{}, RNode{2144, 2154, RTip{}, RTip{}}}}

def t41_1749() -> RT:
  RNode{2199, 2435, RNode{2192, 2193, RTip{}, RTip{}}, RNode{2437, 2444, RTip{}, RNode{2447, 2448, RTip{}, RTip{}}}}

def t41_1750() -> RT:
  RNode{2486, 2489, RNode{2474, 2480, RTip{}, RNode{2482, 2482, RTip{}, RTip{}}}, RNode{2492, 2500, RTip{}, RNode{2503, 2504, RTip{}, RTip{}}}}

def t41_1751() -> RT:
  RNode{2527, 2531, RNode{2519, 2519, RTip{}, RNode{2524, 2525, RTip{}, RTip{}}}, RNode{2534, 2558, RTip{}, RNode{2561, 2563, RTip{}, RTip{}}}}

def t41_1752() -> RT:
  RNode{2602, 2608, RNode{2575, 2576, RTip{}, RNode{2579, 2600, RTip{}, RTip{}}}, RNode{2610, 2611, RTip{}, RNode{2613, 2614, RTip{}, RTip{}}}}

def t41_1753() -> RT:
  RNode{2622, 2626, RNode{2620, 2620, RTip{}, RTip{}}, RNode{2631, 2632, RTip{}, RNode{2635, 2637, RTip{}, RTip{}}}}

def t41_1754() -> RT:
  RNode{2662, 2678, RNode{2649, 2652, RTip{}, RNode{2654, 2654, RTip{}, RTip{}}}, RNode{2689, 2691, RTip{}, RNode{2693, 2701, RTip{}, RTip{}}}}

def t41_1755() -> RT:
  RNode{2738, 2739, RNode{2707, 2728, RTip{}, RNode{2730, 2736, RTip{}, RTip{}}}, RNode{2741, 2745, RTip{}, RNode{2748, 2757, RTip{}, RTip{}}}}

def t41_1756() -> RT:
  RNode{2784, 2787, RNode{2763, 2765, RTip{}, RNode{2768, 2768, RTip{}, RTip{}}}, RNode{2790, 2801, RTip{}, RNode{2809, 2815, RTip{}, RTip{}}}}

def t41_1757() -> RT:
  RNode{2831, 2832, RNode{2821, 2828, RTip{}, RTip{}}, RNode{2835, 2856, RTip{}, RNode{2858, 2864, RTip{}, RTip{}}}}

def t41_1758() -> RT:
  RNode{2887, 2888, RNode{2869, 2873, RTip{}, RNode{2876, 2884, RTip{}, RTip{}}}, RNode{2891, 2893, RTip{}, RNode{2901, 2903, RTip{}, RTip{}}}}

def t41_1759() -> RT:
  RNode{2946, 2947, RNode{2911, 2915, RTip{}, RNode{2918, 2935, RTip{}, RTip{}}}, RNode{2949, 2954, RTip{}, RNode{2958, 2960, RTip{}, RTip{}}}}

def t41_1760() -> RT:
  RNode{2974, 2975, RNode{2969, 2970, RTip{}, RNode{2972, 2972, RTip{}, RTip{}}}, RNode{2979, 2980, RTip{}, RNode{2984, 2986, RTip{}, RTip{}}}}

def t41_1744() -> RT:
  RNode{2616, 2617, RNode{2160, 2190, RNode{1488, 1514, RNode{910, 929, t41_1745(), t41_1746()}, RNode{1984, 2042, t41_1747(), t41_1748()}}, RNode{2507, 2510, RNode{2451, 2472, t41_1749(), t41_1750()}, RNode{2565, 2570, t41_1751(), t41_1752()}}}, RNode{2817, 2819, RNode{2703, 2705, RNode{2641, 2641, t41_1753(), t41_1754()}, RNode{2759, 2761, t41_1755(), t41_1756()}}, RNode{2908, 2909, RNode{2866, 2867, t41_1757(), t41_1758()}, RNode{2962, 2965, t41_1759(), t41_1760()}}}}

def t41_1762() -> RT:
  RNode{3014, 3016, RNode{3006, 3010, RTip{}, RTip{}}, RNode{3018, 3021, RTip{}, RNode{3024, 3024, RTip{}, RTip{}}}}

def t41_1763() -> RT:
  RNode{3086, 3088, RNode{3046, 3066, RTip{}, RNode{3072, 3084, RTip{}, RTip{}}}, RNode{3090, 3112, RTip{}, RNode{3114, 3129, RTip{}, RTip{}}}}

def t41_1764() -> RT:
  RNode{3157, 3158, RNode{3142, 3144, RTip{}, RNode{3146, 3149, RTip{}, RTip{}}}, RNode{3160, 3162, RTip{}, RNode{3165, 3165, RTip{}, RTip{}}}}

def t41_1765() -> RT:
  RNode{3214, 3216, RNode{3174, 3183, RTip{}, RNode{3191, 3212, RTip{}, RTip{}}}, RNode{3218, 3240, RTip{}, RNode{3242, 3251, RTip{}, RTip{}}}}

def t41_1766() -> RT:
  RNode{3270, 3272, RNode{3260, 3268, RTip{}, RTip{}}, RNode{3274, 3277, RTip{}, RNode{3285, 3286, RTip{}, RTip{}}}}

def t41_1767() -> RT:
  RNode{3313, 3315, RNode{3296, 3299, RTip{}, RNode{3302, 3311, RTip{}, RTip{}}}, RNode{3328, 3340, RTip{}, RNode{3342, 3344, RTip{}, RTip{}}}}

def t41_1768() -> RT:
  RNode{3412, 3427, RNode{3398, 3400, RTip{}, RNode{3402, 3407, RTip{}, RTip{}}}, RNode{3430, 3455, RTip{}, RNode{3457, 3459, RTip{}, RTip{}}}}

def t41_1769() -> RT:
  RNode{3517, 3517, RNode{3482, 3505, RTip{}, RNode{3507, 3515, RTip{}, RTip{}}}, RNode{3520, 3526, RTip{}, RNode{3530, 3530, RTip{}, RTip{}}}}

def t41_1770() -> RT:
  RNode{3544, 3551, RNode{3542, 3542, RTip{}, RTip{}}, RNode{3558, 3567, RTip{}, RNode{3570, 3572, RTip{}, RTip{}}}}

def t41_1771() -> RT:
  RNode{3716, 3716, RNode{3647, 3675, RTip{}, RNode{3713, 3714, RTip{}, RTip{}}}, RNode{3718, 3722, RTip{}, RNode{3724, 3747, RTip{}, RTip{}}}}

def t41_1772() -> RT:
  RNode{3782, 3782, RNode{3751, 3773, RTip{}, RNode{3776, 3780, RTip{}, RTip{}}}, RNode{3784, 3790, RTip{}, RNode{3792, 3801, RTip{}, RTip{}}}}

def t41_1773() -> RT:
  RNode{3953, 3991, RNode{3840, 3911, RTip{}, RNode{3913, 3948, RTip{}, RTip{}}}, RNode{3993, 4028, RTip{}, RNode{4030, 4044, RTip{}, RTip{}}}}

def t41_1774() -> RT:
  RNode{4295, 4295, RNode{4096, 4293, RTip{}, RTip{}}, RNode{4301, 4301, RTip{}, RNode{4304, 4680, RTip{}, RTip{}}}}

def t41_1775() -> RT:
  RNode{4698, 4701, RNode{4688, 4694, RTip{}, RNode{4696, 4696, RTip{}, RTip{}}}, RNode{4704, 4744, RTip{}, RNode{4746, 4749, RTip{}, RTip{}}}}

def t41_1776() -> RT:
  RNode{4800, 4800, RNode{4786, 4789, RTip{}, RNode{4792, 4798, RTip{}, RTip{}}}, RNode{4802, 4805, RTip{}, RNode{4808, 4822, RTip{}, RTip{}}}}

def t41_1777() -> RT:
  RNode{4957, 4988, RNode{4882, 4885, RTip{}, RNode{4888, 4954, RTip{}, RTip{}}}, RNode{4992, 5017, RTip{}, RNode{5024, 5109, RTip{}, RTip{}}}}

def t41_1761() -> RT:
  RNode{3535, 3540, RNode{3253, 3257, RNode{3132, 3140, RNode{3031, 3031, t41_1762(), t41_1763()}, RNode{3168, 3171, t41_1764(), t41_1765()}}, RNode{3346, 3396, RNode{3293, 3294, t41_1766(), t41_1767()}, RNode{3461, 3478, t41_1768(), t41_1769()}}}, RNode{4046, 4058, RNode{3749, 3749, RNode{3585, 3642, t41_1770(), t41_1771()}, RNode{3804, 3807, t41_1772(), t41_1773()}}, RNode{4752, 4784, RNode{4682, 4685, t41_1774(), t41_1775()}, RNode{4824, 4880, t41_1776(), t41_1777()}}}}

def t41_1779() -> RT:
  RNode{5792, 5880, RNode{5120, 5788, RTip{}, RTip{}}, RNode{5888, 5909, RTip{}, RNode{5919, 5942, RTip{}, RTip{}}}}

def t41_1780() -> RT:
  RNode{6002, 6003, RNode{5984, 5996, RTip{}, RNode{5998, 6000, RTip{}, RTip{}}}, RNode{6016, 6109, RTip{}, RNode{6112, 6121, RTip{}, RTip{}}}}

def t41_1781() -> RT:
  RNode{6176, 6264, RNode{6144, 6169, RTip{}, RTip{}}, RNode{6272, 6314, RTip{}, RNode{6320, 6389, RTip{}, RTip{}}}}

def t41_1782() -> RT:
  RNode{6464, 6464, RNode{6432, 6443, RTip{}, RNode{6448, 6459, RTip{}, RTip{}}}, RNode{6468, 6509, RTip{}, RNode{6512, 6516, RTip{}, RTip{}}}}

def t41_1783() -> RT:
  RNode{6608, 6618, RNode{6576, 6601, RTip{}, RTip{}}, RNode{6622, 6683, RTip{}, RNode{6686, 6750, RTip{}, RTip{}}}}

def t41_1784() -> RT:
  RNode{6816, 6829, RNode{6783, 6793, RTip{}, RNode{6800, 6809, RTip{}, RTip{}}}, RNode{6832, 6862, RTip{}, RNode{6912, 6988, RTip{}, RTip{}}}}

def t41_1785() -> RT:
  RNode{7245, 7306, RNode{7164, 7223, RTip{}, RNode{7227, 7241, RTip{}, RTip{}}}, RNode{7312, 7354, RTip{}, RNode{7357, 7367, RTip{}, RTip{}}}}

def t41_1786() -> RT:
  RNode{7968, 8005, RNode{7424, 7957, RTip{}, RNode{7960, 7965, RTip{}, RTip{}}}, RNode{8008, 8013, RTip{}, RNode{8016, 8023, RTip{}, RTip{}}}}

def t41_1787() -> RT:
  RNode{8029, 8029, RNode{8027, 8027, RTip{}, RTip{}}, RNode{8031, 8061, RTip{}, RNode{8064, 8116, RTip{}, RTip{}}}}

def t41_1788() -> RT:
  RNode{8157, 8175, RNode{8134, 8147, RTip{}, RNode{8150, 8155, RTip{}, RTip{}}}, RNode{8178, 8180, RTip{}, RNode{8182, 8190, RTip{}, RTip{}}}}

def t41_1789() -> RT:
  RNode{8336, 8348, RNode{8294, 8305, RTip{}, RNode{8308, 8334, RTip{}, RTip{}}}, RNode{8352, 8384, RTip{}, RNode{8400, 8432, RTip{}, RTip{}}}}

def t41_1790() -> RT:
  RNode{9312, 11123, RNode{8592, 9257, RTip{}, RNode{9280, 9290, RTip{}, RTip{}}}, RNode{11126, 11157, RTip{}, RNode{11159, 11507, RTip{}, RTip{}}}}

def t41_1791() -> RT:
  RNode{11565, 11565, RNode{11559, 11559, RTip{}, RTip{}}, RNode{11568, 11623, RTip{}, RNode{11631, 11632, RTip{}, RTip{}}}}

def t41_1792() -> RT:
  RNode{11696, 11702, RNode{11680, 11686, RTip{}, RNode{11688, 11694, RTip{}, RTip{}}}, RNode{11704, 11710, RTip{}, RNode{11712, 11718, RTip{}, RTip{}}}}

def t41_1793() -> RT:
  RNode{11744, 11869, RNode{11728, 11734, RTip{}, RNode{11736, 11742, RTip{}, RTip{}}}, RNode{11904, 11929, RTip{}, RNode{11931, 12019, RTip{}, RTip{}}}}

def t41_1794() -> RT:
  RNode{12441, 12543, RNode{12272, 12351, RTip{}, RNode{12353, 12438, RTip{}, RTip{}}}, RNode{12549, 12591, RTip{}, RNode{12593, 12686, RTip{}, RTip{}}}}

def t41_1778() -> RT:
  RNode{8025, 8025, RNode{6528, 6571, RNode{6128, 6137, RNode{5952, 5971, t41_1779(), t41_1780()}, RNode{6400, 6430, t41_1781(), t41_1782()}}, RNode{6990, 7155, RNode{6752, 6780, t41_1783(), t41_1784()}, RNode{7376, 7418, t41_1785(), t41_1786()}}}, RNode{11513, 11557, RNode{8192, 8292, RNode{8118, 8132, t41_1787(), t41_1788()}, RNode{8448, 8587, t41_1789(), t41_1790()}}, RNode{11720, 11726, RNode{11647, 11670, t41_1791(), t41_1792()}, RNode{12032, 12245, t41_1793(), t41_1794()}}}}

def t41_1796() -> RT:
  RNode{12832, 42124, RNode{12783, 12830, RTip{}, RTip{}}, RNode{42128, 42182, RTip{}, RNode{42192, 42539, RTip{}, RTip{}}}}

def t41_1797() -> RT:
  RNode{42963, 42963, RNode{42752, 42957, RTip{}, RNode{42960, 42961, RTip{}, RTip{}}}, RNode{42965, 42972, RTip{}, RNode{42994, 43052, RTip{}, RTip{}}}}

def t41_1798() -> RT:
  RNode{43214, 43225, RNode{43072, 43127, RTip{}, RNode{43136, 43205, RTip{}, RTip{}}}, RNode{43232, 43347, RTip{}, RNode{43359, 43388, RTip{}, RTip{}}}}

def t41_1799() -> RT:
  RNode{43520, 43574, RNode{43471, 43481, RTip{}, RNode{43486, 43518, RTip{}, RTip{}}}, RNode{43584, 43597, RTip{}, RNode{43600, 43609, RTip{}, RTip{}}}}

def t41_1800() -> RT:
  RNode{43777, 43782, RNode{43739, 43766, RTip{}, RTip{}}, RNode{43785, 43790, RTip{}, RNode{43793, 43798, RTip{}, RTip{}}}}

def t41_1801() -> RT:
  RNode{43888, 44013, RNode{43816, 43822, RTip{}, RNode{43824, 43883, RTip{}, RTip{}}}, RNode{44016, 44025, RTip{}, RNode{44032, 55203, RTip{}, RTip{}}}}

def t41_1802() -> RT:
  RNode{64112, 64217, RNode{55243, 55291, RTip{}, RNode{55296, 64109, RTip{}, RTip{}}}, RNode{64256, 64262, RTip{}, RNode{64275, 64279, RTip{}, RTip{}}}}

def t41_1803() -> RT:
  RNode{64320, 64321, RNode{64312, 64316, RTip{}, RNode{64318, 64318, RTip{}, RTip{}}}, RNode{64323, 64324, RTip{}, RNode{64326, 64450, RTip{}, RTip{}}}}

def t41_1804() -> RT:
  RNode{64975, 64975, RNode{64914, 64967, RTip{}, RTip{}}, RNode{65008, 65049, RTip{}, RNode{65056, 65106, RTip{}, RTip{}}}}

def t41_1805() -> RT:
  RNode{65142, 65276, RNode{65128, 65131, RTip{}, RNode{65136, 65140, RTip{}, RTip{}}}, RNode{65279, 65279, RTip{}, RNode{65281, 65470, RTip{}, RTip{}}}}

def t41_1806() -> RT:
  RNode{65498, 65500, RNode{65482, 65487, RTip{}, RNode{65490, 65495, RTip{}, RTip{}}}, RNode{65504, 65510, RTip{}, RNode{65512, 65518, RTip{}, RTip{}}}}

def t41_1807() -> RT:
  RNode{65576, 65594, RNode{65536, 65547, RTip{}, RNode{65549, 65574, RTip{}, RTip{}}}, RNode{65596, 65597, RTip{}, RNode{65599, 65613, RTip{}, RTip{}}}}

def t41_1808() -> RT:
  RNode{65792, 65794, RNode{65664, 65786, RTip{}, RTip{}}, RNode{65799, 65843, RTip{}, RNode{65847, 65934, RTip{}, RTip{}}}}

def t41_1809() -> RT:
  RNode{66176, 66204, RNode{65952, 65952, RTip{}, RNode{66000, 66045, RTip{}, RTip{}}}, RNode{66208, 66256, RTip{}, RNode{66272, 66299, RTip{}, RTip{}}}}

def t41_1810() -> RT:
  RNode{66432, 66461, RNode{66349, 66378, RTip{}, RNode{66384, 66426, RTip{}, RTip{}}}, RNode{66463, 66499, RTip{}, RNode{66504, 66517, RTip{}, RTip{}}}}

def t41_1811() -> RT:
  RNode{66776, 66811, RNode{66720, 66729, RTip{}, RNode{66736, 66771, RTip{}, RTip{}}}, RNode{66816, 66855, RTip{}, RNode{66864, 66915, RTip{}, RTip{}}}}

def t41_1795() -> RT:
  RNode{64467, 64911, RNode{43612, 43714, RNode{43056, 43065, RNode{42560, 42743, t41_1796(), t41_1797()}, RNode{43392, 43469, t41_1798(), t41_1799()}}, RNode{55216, 55238, RNode{43808, 43814, t41_1800(), t41_1801()}, RNode{64285, 64310, t41_1802(), t41_1803()}}}, RNode{65616, 65629, RNode{65474, 65479, RNode{65108, 65126, t41_1804(), t41_1805()}, RNode{65529, 65533, t41_1806(), t41_1807()}}, RNode{66304, 66339, RNode{65936, 65948, t41_1808(), t41_1809()}, RNode{66560, 66717, t41_1810(), t41_1811()}}}}

def t41_1813() -> RT:
  RNode{66956, 66962, RNode{66940, 66954, RTip{}, RTip{}}, RNode{66964, 66965, RTip{}, RNode{66967, 66977, RTip{}, RTip{}}}}

def t41_1814() -> RT:
  RNode{67008, 67059, RNode{66995, 67001, RTip{}, RNode{67003, 67004, RTip{}, RTip{}}}, RNode{67072, 67382, RTip{}, RNode{67392, 67413, RTip{}, RTip{}}}}

def t41_1815() -> RT:
  RNode{67463, 67504, RNode{67456, 67461, RTip{}, RTip{}}, RNode{67506, 67514, RTip{}, RNode{67584, 67589, RTip{}, RTip{}}}}

def t41_1816() -> RT:
  RNode{67644, 67644, RNode{67594, 67637, RTip{}, RNode{67639, 67640, RTip{}, RTip{}}}, RNode{67647, 67669, RTip{}, RNode{67671, 67742, RTip{}, RTip{}}}}

def t41_1817() -> RT:
  RNode{67828, 67829, RNode{67808, 67826, RTip{}, RTip{}}, RNode{67835, 67867, RTip{}, RNode{67871, 67897, RTip{}, RTip{}}}}

def t41_1818() -> RT:
  RNode{68050, 68099, RNode{67968, 68023, RTip{}, RNode{68028, 68047, RTip{}, RTip{}}}, RNode{68101, 68102, RTip{}, RNode{68108, 68115, RTip{}, RTip{}}}}

def t41_1819() -> RT:
  RNode{68159, 68168, RNode{68121, 68149, RTip{}, RNode{68152, 68154, RTip{}, RTip{}}}, RNode{68176, 68184, RTip{}, RNode{68192, 68255, RTip{}, RTip{}}}}

def t41_1820() -> RT:
  RNode{68409, 68437, RNode{68331, 68342, RTip{}, RNode{68352, 68405, RTip{}, RTip{}}}, RNode{68440, 68466, RTip{}, RNode{68472, 68497, RTip{}, RTip{}}}}

def t41_1821() -> RT:
  RNode{68608, 68680, RNode{68521, 68527, RTip{}, RTip{}}, RNode{68736, 68786, RTip{}, RNode{68800, 68850, RTip{}, RTip{}}}}

def t41_1822() -> RT:
  RNode{68969, 68997, RNode{68912, 68921, RTip{}, RNode{68928, 68965, RTip{}, RTip{}}}, RNode{69006, 69007, RTip{}, RNode{69216, 69246, RTip{}, RTip{}}}}

def t41_1823() -> RT:
  RNode{69314, 69316, RNode{69291, 69293, RTip{}, RNode{69296, 69297, RTip{}, RTip{}}}, RNode{69372, 69415, RTip{}, RNode{69424, 69465, RTip{}, RTip{}}}}

def t41_1824() -> RT:
  RNode{69632, 69709, RNode{69552, 69579, RTip{}, RNode{69600, 69622, RTip{}, RTip{}}}, RNode{69714, 69749, RTip{}, RNode{69759, 69826, RTip{}, RTip{}}}}

def t41_1825() -> RT:
  RNode{69872, 69881, RNode{69840, 69864, RTip{}, RTip{}}, RNode{69888, 69940, RTip{}, RNode{69942, 69959, RTip{}, RTip{}}}}

def t41_1826() -> RT:
  RNode{70144, 70161, RNode{70016, 70111, RTip{}, RNode{70113, 70132, RTip{}, RTip{}}}, RNode{70163, 70209, RTip{}, RNode{70272, 70278, RTip{}, RTip{}}}}

def t41_1827() -> RT:
  RNode{70303, 70313, RNode{70282, 70285, RTip{}, RNode{70287, 70301, RTip{}, RTip{}}}, RNode{70320, 70378, RTip{}, RNode{70384, 70393, RTip{}, RTip{}}}}

def t41_1828() -> RT:
  RNode{70419, 70440, RNode{70405, 70412, RTip{}, RNode{70415, 70416, RTip{}, RTip{}}}, RNode{70442, 70448, RTip{}, RNode{70450, 70451, RTip{}, RTip{}}}}

def t41_1812() -> RT:
  RNode{68505, 68508, RNode{67751, 67759, RNode{67424, 67431, RNode{66979, 66993, t41_1813(), t41_1814()}, RNode{67592, 67592, t41_1815(), t41_1816()}}, RNode{68117, 68119, RNode{67903, 67903, t41_1817(), t41_1818()}, RNode{68288, 68326, t41_1819(), t41_1820()}}}, RNode{69837, 69837, RNode{69248, 69289, RNode{68858, 68903, t41_1821(), t41_1822()}, RNode{69488, 69513, t41_1823(), t41_1824()}}, RNode{70280, 70280, RNode{69968, 70006, t41_1825(), t41_1826()}, RNode{70400, 70403, t41_1827(), t41_1828()}}}}

def t41_1830() -> RT:
  RNode{70471, 70472, RNode{70459, 70468, RTip{}, RTip{}}, RNode{70475, 70477, RTip{}, RNode{70480, 70480, RTip{}, RTip{}}}}

def t41_1831() -> RT:
  RNode{70512, 70516, RNode{70493, 70499, RTip{}, RNode{70502, 70508, RTip{}, RTip{}}}, RNode{70528, 70537, RTip{}, RNode{70539, 70539, RTip{}, RTip{}}}}

def t41_1832() -> RT:
  RNode{70594, 70594, RNode{70544, 70581, RTip{}, RNode{70583, 70592, RTip{}, RTip{}}}, RNode{70597, 70597, RTip{}, RNode{70599, 70602, RTip{}, RTip{}}}}

def t41_1833() -> RT:
  RNode{70656, 70747, RNode{70615, 70616, RTip{}, RNode{70625, 70626, RTip{}, RTip{}}}, RNode{70749, 70753, RTip{}, RNode{70784, 70855, RTip{}, RTip{}}}}

def t41_1834() -> RT:
  RNode{71096, 71133, RNode{71040, 71093, RTip{}, RTip{}}, RNode{71168, 71236, RTip{}, RNode{71248, 71257, RTip{}, RTip{}}}}

def t41_1835() -> RT:
  RNode{71376, 71395, RNode{71296, 71353, RTip{}, RNode{71360, 71369, RTip{}, RTip{}}}, RNode{71424, 71450, RTip{}, RNode{71453, 71467, RTip{}, RTip{}}}}

def t41_1836() -> RT:
  RNode{71935, 71942, RNode{71680, 71739, RTip{}, RNode{71840, 71922, RTip{}, RTip{}}}, RNode{71945, 71945, RTip{}, RNode{71948, 71955, RTip{}, RTip{}}}}

def t41_1837() -> RT:
  RNode{71995, 72006, RNode{71960, 71989, RTip{}, RNode{71991, 71992, RTip{}, RTip{}}}, RNode{72016, 72025, RTip{}, RNode{72096, 72103, RTip{}, RTip{}}}}

def t41_1838() -> RT:
  RNode{72192, 72263, RNode{72154, 72164, RTip{}, RTip{}}, RNode{72272, 72354, RTip{}, RNode{72368, 72440, RTip{}, RTip{}}}}

def t41_1839() -> RT:
  RNode{72704, 72712, RNode{72640, 72673, RTip{}, RNode{72688, 72697, RTip{}, RTip{}}}, RNode{72714, 72758, RTip{}, RNode{72760, 72773, RTip{}, RTip{}}}}

def t41_1840() -> RT:
  RNode{72873, 72886, RNode{72816, 72847, RTip{}, RNode{72850, 72871, RTip{}, RTip{}}}, RNode{72960, 72966, RTip{}, RNode{72968, 72969, RTip{}, RTip{}}}}

def t41_1841() -> RT:
  RNode{73023, 73031, RNode{73018, 73018, RTip{}, RNode{73020, 73021, RTip{}, RTip{}}}, RNode{73040, 73049, RTip{}, RNode{73056, 73061, RTip{}, RTip{}}}}

def t41_1842() -> RT:
  RNode{73104, 73105, RNode{73066, 73102, RTip{}, RTip{}}, RNode{73107, 73112, RTip{}, RNode{73120, 73129, RTip{}, RTip{}}}}

def t41_1843() -> RT:
  RNode{73534, 73562, RNode{73472, 73488, RTip{}, RNode{73490, 73530, RTip{}, RTip{}}}, RNode{73648, 73648, RTip{}, RNode{73664, 73713, RTip{}, RTip{}}}}

def t41_1844() -> RT:
  RNode{74880, 75075, RNode{74752, 74862, RTip{}, RNode{74864, 74868, RTip{}, RTip{}}}, RNode{77712, 77810, RTip{}, RNode{77824, 78933, RTip{}, RTip{}}}}

def t41_1845() -> RT:
  RNode{92160, 92728, RNode{82944, 83526, RTip{}, RNode{90368, 90425, RTip{}, RTip{}}}, RNode{92736, 92766, RTip{}, RNode{92768, 92777, RTip{}, RTip{}}}}

def t41_1829() -> RT:
  RNode{72106, 72151, RNode{70864, 70873, RNode{70542, 70542, RNode{70487, 70487, t41_1830(), t41_1831()}, RNode{70604, 70613, t41_1832(), t41_1833()}}, RNode{71472, 71494, RNode{71264, 71276, t41_1834(), t41_1835()}, RNode{71957, 71958, t41_1836(), t41_1837()}}}, RNode{73063, 73064, RNode{72784, 72812, RNode{72448, 72457, t41_1838(), t41_1839()}, RNode{72971, 73014, t41_1840(), t41_1841()}}, RNode{73727, 74649, RNode{73440, 73464, t41_1842(), t41_1843()}, RNode{78944, 82938, t41_1844(), t41_1845()}}}}

def t41_1847() -> RT:
  RNode{92880, 92909, RNode{92864, 92873, RTip{}, RTip{}}, RNode{92912, 92917, RTip{}, RNode{92928, 92997, RTip{}, RTip{}}}}

def t41_1848() -> RT:
  RNode{93053, 93071, RNode{93019, 93025, RTip{}, RNode{93027, 93047, RTip{}, RTip{}}}, RNode{93504, 93561, RTip{}, RNode{93760, 93850, RTip{}, RTip{}}}}

def t41_1849() -> RT:
  RNode{94095, 94111, RNode{94031, 94087, RTip{}, RTip{}}, RNode{94176, 94180, RTip{}, RNode{94192, 94193, RTip{}, RTip{}}}}

def t41_1850() -> RT:
  RNode{110576, 110579, RNode{100352, 101589, RTip{}, RNode{101631, 101640, RTip{}, RTip{}}}, RNode{110581, 110587, RTip{}, RNode{110589, 110590, RTip{}, RTip{}}}}

def t41_1851() -> RT:
  RNode{110928, 110930, RNode{110898, 110898, RTip{}, RTip{}}, RNode{110933, 110933, RTip{}, RNode{110948, 110951, RTip{}, RTip{}}}}

def t41_1852() -> RT:
  RNode{113792, 113800, RNode{113664, 113770, RTip{}, RNode{113776, 113788, RTip{}, RTip{}}}, RNode{113808, 113817, RTip{}, RNode{113820, 113827, RTip{}, RTip{}}}}

def t41_1853() -> RT:
  RNode{118576, 118598, RNode{118016, 118451, RTip{}, RNode{118528, 118573, RTip{}, RTip{}}}, RNode{118608, 118723, RTip{}, RNode{118784, 119029, RTip{}, RTip{}}}}

def t41_1854() -> RT:
  RNode{119488, 119507, RNode{119081, 119274, RTip{}, RNode{119296, 119365, RTip{}, RTip{}}}, RNode{119520, 119539, RTip{}, RNode{119552, 119638, RTip{}, RTip{}}}}

def t41_1855() -> RT:
  RNode{119894, 119964, RNode{119808, 119892, RTip{}, RTip{}}, RNode{119966, 119967, RTip{}, RNode{119970, 119970, RTip{}, RTip{}}}}

def t41_1856() -> RT:
  RNode{119995, 119995, RNode{119977, 119980, RTip{}, RNode{119982, 119993, RTip{}, RTip{}}}, RNode{119997, 120003, RTip{}, RNode{120005, 120069, RTip{}, RTip{}}}}

def t41_1857() -> RT:
  RNode{120094, 120121, RNode{120077, 120084, RTip{}, RNode{120086, 120092, RTip{}, RTip{}}}, RNode{120123, 120126, RTip{}, RNode{120128, 120132, RTip{}, RTip{}}}}

def t41_1858() -> RT:
  RNode{120488, 120779, RNode{120138, 120144, RTip{}, RNode{120146, 120485, RTip{}, RTip{}}}, RNode{120782, 121483, RTip{}, RNode{121499, 121503, RTip{}, RTip{}}}}

def t41_1859() -> RT:
  RNode{122661, 122666, RNode{122624, 122654, RTip{}, RTip{}}, RNode{122880, 122886, RTip{}, RNode{122888, 122904, RTip{}, RTip{}}}}

def t41_1860() -> RT:
  RNode{122928, 122989, RNode{122915, 122916, RTip{}, RNode{122918, 122922, RTip{}, RTip{}}}, RNode{123023, 123023, RTip{}, RNode{123136, 123180, RTip{}, RTip{}}}}

def t41_1861() -> RT:
  RNode{123536, 123566, RNode{123200, 123209, RTip{}, RNode{123214, 123215, RTip{}, RTip{}}}, RNode{123584, 123641, RTip{}, RNode{123647, 123647, RTip{}, RTip{}}}}

def t41_1862() -> RT:
  RNode{124896, 124902, RNode{124368, 124410, RTip{}, RNode{124415, 124415, RTip{}, RTip{}}}, RNode{124904, 124907, RTip{}, RNode{124909, 124910, RTip{}, RTip{}}}}

def t41_1846() -> RT:
  RNode{119648, 119672, RNode{110592, 110882, RNode{93952, 94026, RNode{93008, 93017, t41_1847(), t41_1848()}, RNode{94208, 100343, t41_1849(), t41_1850()}}, RNode{117760, 118009, RNode{110960, 111355, t41_1851(), t41_1852()}, RNode{119040, 119078, t41_1853(), t41_1854()}}}, RNode{121505, 121519, RNode{120071, 120074, RNode{119973, 119974, t41_1855(), t41_1856()}, RNode{120134, 120134, t41_1857(), t41_1858()}}, RNode{123184, 123197, RNode{122907, 122913, t41_1859(), t41_1860()}, RNode{124112, 124153, t41_1861(), t41_1862()}}}}

def t41_1864() -> RT:
  RNode{125127, 125142, RNode{124928, 125124, RTip{}, RTip{}}, RNode{125184, 125259, RTip{}, RNode{125264, 125273, RTip{}, RTip{}}}}

def t41_1865() -> RT:
  RNode{126464, 126467, RNode{126065, 126132, RTip{}, RNode{126209, 126269, RTip{}, RTip{}}}, RNode{126469, 126495, RTip{}, RNode{126497, 126498, RTip{}, RTip{}}}}

def t41_1866() -> RT:
  RNode{126516, 126519, RNode{126503, 126503, RTip{}, RNode{126505, 126514, RTip{}, RTip{}}}, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}}

def t41_1867() -> RT:
  RNode{126539, 126539, RNode{126535, 126535, RTip{}, RNode{126537, 126537, RTip{}, RTip{}}}, RNode{126541, 126543, RTip{}, RNode{126545, 126546, RTip{}, RTip{}}}}

def t41_1868() -> RT:
  RNode{126553, 126553, RNode{126551, 126551, RTip{}, RTip{}}, RNode{126555, 126555, RTip{}, RNode{126557, 126557, RTip{}, RTip{}}}}

def t41_1869() -> RT:
  RNode{126567, 126570, RNode{126561, 126562, RTip{}, RNode{126564, 126564, RTip{}, RTip{}}}, RNode{126572, 126578, RTip{}, RNode{126580, 126583, RTip{}, RTip{}}}}

def t41_1870() -> RT:
  RNode{126603, 126619, RNode{126590, 126590, RTip{}, RNode{126592, 126601, RTip{}, RTip{}}}, RNode{126625, 126627, RTip{}, RNode{126629, 126633, RTip{}, RTip{}}}}

def t41_1871() -> RT:
  RNode{127024, 127123, RNode{126704, 126705, RTip{}, RNode{126976, 127019, RTip{}, RTip{}}}, RNode{127136, 127150, RTip{}, RNode{127153, 127167, RTip{}, RTip{}}}}

def t41_1872() -> RT:
  RNode{127232, 127405, RNode{127185, 127221, RTip{}, RTip{}}, RNode{127462, 127490, RTip{}, RNode{127504, 127547, RTip{}, RTip{}}}}

def t41_1873() -> RT:
  RNode{127744, 128727, RNode{127568, 127569, RTip{}, RNode{127584, 127589, RTip{}, RTip{}}}, RNode{128732, 128748, RTip{}, RNode{128752, 128764, RTip{}, RTip{}}}}

def t41_1874() -> RT:
  RNode{129008, 129008, RNode{128891, 128985, RTip{}, RNode{128992, 129003, RTip{}, RTip{}}}, RNode{129024, 129035, RTip{}, RNode{129040, 129095, RTip{}, RTip{}}}}

def t41_1875() -> RT:
  RNode{129200, 129211, RNode{129120, 129159, RTip{}, RNode{129168, 129197, RTip{}, RTip{}}}, RNode{129216, 129217, RTip{}, RNode{129280, 129619, RTip{}, RTip{}}}}

def t41_1876() -> RT:
  RNode{129664, 129673, RNode{129648, 129660, RTip{}, RTip{}}, RNode{129679, 129734, RTip{}, RNode{129742, 129756, RTip{}, RTip{}}}}

def t41_1877() -> RT:
  RNode{129940, 130041, RNode{129776, 129784, RTip{}, RNode{129792, 129938, RTip{}, RTip{}}}, RNode{131072, 173791, RTip{}, RNode{173824, 177977, RTip{}, RTip{}}}}

def t41_1878() -> RT:
  RNode{191472, 192093, RNode{178208, 183969, RTip{}, RNode{183984, 191456, RTip{}, RTip{}}}, RNode{194560, 195101, RTip{}, RNode{196608, 201546, RTip{}, RTip{}}}}

def t41_1879() -> RT:
  RNode{917760, 917999, RNode{917505, 917505, RTip{}, RNode{917536, 917631, RTip{}, RTip{}}}, RNode{983040, 1048573, RTip{}, RNode{1048576, 1114109, RTip{}, RTip{}}}}

def t41_1863() -> RT:
  RNode{127169, 127183, RNode{126548, 126548, RNode{126500, 126500, RNode{125278, 125279, t41_1864(), t41_1865()}, RNode{126530, 126530, t41_1866(), t41_1867()}}, RNode{126585, 126588, RNode{126559, 126559, t41_1868(), t41_1869()}, RNode{126635, 126651, t41_1870(), t41_1871()}}}, RNode{129632, 129645, RNode{128768, 128886, RNode{127552, 127560, t41_1872(), t41_1873()}, RNode{129104, 129113, t41_1874(), t41_1875()}}, RNode{177984, 178205, RNode{129759, 129769, t41_1876(), t41_1877()}, RNode{201552, 205743, t41_1878(), t41_1879()}}}}

def t41() -> RT:
  RNode{66927, 66938, RNode{5112, 5117, RNode{2990, 3001, t41_1744(), t41_1761()}, RNode{12688, 12773, t41_1778(), t41_1795()}}, RNode{92782, 92862, RNode{70453, 70457, t41_1812(), t41_1829()}, RNode{124912, 124926, t41_1846(), t41_1863()}}}

def up_41(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t41(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t41(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t41(), True{}, RTip{}, RTip{}}

# \p{Alphabetic}: 757 ranges
def t42_1881() -> RT:
  RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RNode{181, 181, RTip{}, RTip{}}}}

def t42_1882() -> RT:
  RNode{248, 705, RNode{192, 214, RTip{}, RNode{216, 246, RTip{}, RTip{}}}, RNode{710, 721, RTip{}, RNode{736, 740, RTip{}, RTip{}}}}

def t42_1883() -> RT:
  RNode{867, 884, RNode{750, 750, RTip{}, RNode{837, 837, RTip{}, RTip{}}}, RNode{886, 887, RTip{}, RNode{890, 893, RTip{}, RTip{}}}}

def t42_1884() -> RT:
  RNode{908, 908, RNode{902, 902, RTip{}, RNode{904, 906, RTip{}, RTip{}}}, RNode{910, 929, RTip{}, RNode{931, 1013, RTip{}, RTip{}}}}

def t42_1885() -> RT:
  RNode{1369, 1369, RNode{1162, 1327, RTip{}, RNode{1329, 1366, RTip{}, RTip{}}}, RNode{1376, 1416, RTip{}, RNode{1456, 1469, RTip{}, RTip{}}}}

def t42_1886() -> RT:
  RNode{1479, 1479, RNode{1473, 1474, RTip{}, RNode{1476, 1477, RTip{}, RTip{}}}, RNode{1488, 1514, RTip{}, RNode{1519, 1522, RTip{}, RTip{}}}}

def t42_1887() -> RT:
  RNode{1646, 1747, RNode{1568, 1623, RTip{}, RNode{1625, 1631, RTip{}, RTip{}}}, RNode{1749, 1756, RTip{}, RNode{1761, 1768, RTip{}, RTip{}}}}

def t42_1888() -> RT:
  RNode{1808, 1855, RNode{1786, 1788, RTip{}, RNode{1791, 1791, RTip{}, RTip{}}}, RNode{1869, 1969, RTip{}, RNode{1994, 2026, RTip{}, RTip{}}}}

def t42_1889() -> RT:
  RNode{2048, 2071, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2074, 2092, RTip{}, RNode{2112, 2136, RTip{}, RTip{}}}}

def t42_1890() -> RT:
  RNode{2199, 2199, RNode{2160, 2183, RTip{}, RNode{2185, 2190, RTip{}, RTip{}}}, RNode{2208, 2249, RTip{}, RNode{2260, 2271, RTip{}, RTip{}}}}

def t42_1891() -> RT:
  RNode{2382, 2384, RNode{2288, 2363, RTip{}, RNode{2365, 2380, RTip{}, RTip{}}}, RNode{2389, 2403, RTip{}, RNode{2417, 2435, RTip{}, RTip{}}}}

def t42_1892() -> RT:
  RNode{2474, 2480, RNode{2447, 2448, RTip{}, RNode{2451, 2472, RTip{}, RTip{}}}, RNode{2482, 2482, RTip{}, RNode{2486, 2489, RTip{}, RTip{}}}}

def t42_1893() -> RT:
  RNode{2510, 2510, RNode{2503, 2504, RTip{}, RNode{2507, 2508, RTip{}, RTip{}}}, RNode{2519, 2519, RTip{}, RNode{2524, 2525, RTip{}, RTip{}}}}

def t42_1894() -> RT:
  RNode{2561, 2563, RNode{2544, 2545, RTip{}, RNode{2556, 2556, RTip{}, RTip{}}}, RNode{2565, 2570, RTip{}, RNode{2575, 2576, RTip{}, RTip{}}}}

def t42_1895() -> RT:
  RNode{2613, 2614, RNode{2602, 2608, RTip{}, RNode{2610, 2611, RTip{}, RTip{}}}, RNode{2616, 2617, RTip{}, RNode{2622, 2626, RTip{}, RTip{}}}}

def t42_1896() -> RT:
  RNode{2649, 2652, RNode{2635, 2636, RTip{}, RNode{2641, 2641, RTip{}, RTip{}}}, RNode{2654, 2654, RTip{}, RNode{2672, 2677, RTip{}, RTip{}}}}

def t42_1880() -> RT:
  RNode{2036, 2037, RNode{1015, 1153, RNode{748, 748, RNode{186, 186, t42_1881(), t42_1882()}, RNode{895, 895, t42_1883(), t42_1884()}}, RNode{1552, 1562, RNode{1471, 1471, t42_1885(), t42_1886()}, RNode{1773, 1775, t42_1887(), t42_1888()}}}, RNode{2493, 2500, RNode{2275, 2281, RNode{2144, 2154, t42_1889(), t42_1890()}, RNode{2437, 2444, t42_1891(), t42_1892()}}, RNode{2579, 2600, RNode{2527, 2531, t42_1893(), t42_1894()}, RNode{2631, 2632, t42_1895(), t42_1896()}}}}

def t42_1898() -> RT:
  RNode{2703, 2705, RNode{2693, 2701, RTip{}, RTip{}}, RNode{2707, 2728, RTip{}, RNode{2730, 2736, RTip{}, RTip{}}}}

def t42_1899() -> RT:
  RNode{2759, 2761, RNode{2741, 2745, RTip{}, RNode{2749, 2757, RTip{}, RTip{}}}, RNode{2763, 2764, RTip{}, RNode{2768, 2768, RTip{}, RTip{}}}}

def t42_1900() -> RT:
  RNode{2821, 2828, RNode{2809, 2812, RTip{}, RNode{2817, 2819, RTip{}, RTip{}}}, RNode{2831, 2832, RTip{}, RNode{2835, 2856, RTip{}, RTip{}}}}

def t42_1901() -> RT:
  RNode{2877, 2884, RNode{2866, 2867, RTip{}, RNode{2869, 2873, RTip{}, RTip{}}}, RNode{2887, 2888, RTip{}, RNode{2891, 2892, RTip{}, RTip{}}}}

def t42_1902() -> RT:
  RNode{2929, 2929, RNode{2908, 2909, RTip{}, RNode{2911, 2915, RTip{}, RTip{}}}, RNode{2946, 2947, RTip{}, RNode{2949, 2954, RTip{}, RTip{}}}}

def t42_1903() -> RT:
  RNode{2972, 2972, RNode{2962, 2965, RTip{}, RNode{2969, 2970, RTip{}, RTip{}}}, RNode{2974, 2975, RTip{}, RNode{2979, 2980, RTip{}, RTip{}}}}

def t42_1904() -> RT:
  RNode{3014, 3016, RNode{2990, 3001, RTip{}, RNode{3006, 3010, RTip{}, RTip{}}}, RNode{3018, 3020, RTip{}, RNode{3024, 3024, RTip{}, RTip{}}}}

def t42_1905() -> RT:
  RNode{3090, 3112, RNode{3072, 3084, RTip{}, RNode{3086, 3088, RTip{}, RTip{}}}, RNode{3114, 3129, RTip{}, RNode{3133, 3140, RTip{}, RTip{}}}}

def t42_1906() -> RT:
  RNode{3160, 3162, RNode{3146, 3148, RTip{}, RNode{3157, 3158, RTip{}, RTip{}}}, RNode{3165, 3165, RTip{}, RNode{3168, 3171, RTip{}, RTip{}}}}

def t42_1907() -> RT:
  RNode{3218, 3240, RNode{3205, 3212, RTip{}, RNode{3214, 3216, RTip{}, RTip{}}}, RNode{3242, 3251, RTip{}, RNode{3253, 3257, RTip{}, RTip{}}}}

def t42_1908() -> RT:
  RNode{3285, 3286, RNode{3270, 3272, RTip{}, RNode{3274, 3276, RTip{}, RTip{}}}, RNode{3293, 3294, RTip{}, RNode{3296, 3299, RTip{}, RTip{}}}}

def t42_1909() -> RT:
  RNode{3346, 3386, RNode{3328, 3340, RTip{}, RNode{3342, 3344, RTip{}, RTip{}}}, RNode{3389, 3396, RTip{}, RNode{3398, 3400, RTip{}, RTip{}}}}

def t42_1910() -> RT:
  RNode{3423, 3427, RNode{3406, 3406, RTip{}, RNode{3412, 3415, RTip{}, RTip{}}}, RNode{3450, 3455, RTip{}, RNode{3457, 3459, RTip{}, RTip{}}}}

def t42_1911() -> RT:
  RNode{3517, 3517, RNode{3482, 3505, RTip{}, RNode{3507, 3515, RTip{}, RTip{}}}, RNode{3520, 3526, RTip{}, RNode{3535, 3540, RTip{}, RTip{}}}}

def t42_1912() -> RT:
  RNode{3585, 3642, RNode{3544, 3551, RTip{}, RNode{3570, 3571, RTip{}, RTip{}}}, RNode{3648, 3654, RTip{}, RNode{3661, 3661, RTip{}, RTip{}}}}

def t42_1913() -> RT:
  RNode{3724, 3747, RNode{3716, 3716, RTip{}, RNode{3718, 3722, RTip{}, RTip{}}}, RNode{3749, 3749, RTip{}, RNode{3751, 3769, RTip{}, RTip{}}}}

def t42_1897() -> RT:
  RNode{3142, 3144, RNode{2902, 2903, RNode{2784, 2787, RNode{2738, 2739, t42_1898(), t42_1899()}, RNode{2858, 2864, t42_1900(), t42_1901()}}, RNode{2984, 2986, RNode{2958, 2960, t42_1902(), t42_1903()}, RNode{3031, 3031, t42_1904(), t42_1905()}}}, RNode{3402, 3404, RNode{3261, 3268, RNode{3200, 3203, t42_1906(), t42_1907()}, RNode{3313, 3315, t42_1908(), t42_1909()}}, RNode{3542, 3542, RNode{3461, 3478, t42_1910(), t42_1911()}, RNode{3713, 3714, t42_1912(), t42_1913()}}}}

def t42_1915() -> RT:
  RNode{3782, 3782, RNode{3776, 3780, RTip{}, RTip{}}, RNode{3789, 3789, RTip{}, RNode{3804, 3807, RTip{}, RTip{}}}}

def t42_1916() -> RT:
  RNode{3953, 3971, RNode{3904, 3911, RTip{}, RNode{3913, 3948, RTip{}, RTip{}}}, RNode{3976, 3991, RTip{}, RNode{3993, 4028, RTip{}, RTip{}}}}

def t42_1917() -> RT:
  RNode{4176, 4239, RNode{4152, 4152, RTip{}, RNode{4155, 4159, RTip{}, RTip{}}}, RNode{4250, 4253, RTip{}, RNode{4256, 4293, RTip{}, RTip{}}}}

def t42_1918() -> RT:
  RNode{4348, 4680, RNode{4301, 4301, RTip{}, RNode{4304, 4346, RTip{}, RTip{}}}, RNode{4682, 4685, RTip{}, RNode{4688, 4694, RTip{}, RTip{}}}}

def t42_1919() -> RT:
  RNode{4746, 4749, RNode{4698, 4701, RTip{}, RNode{4704, 4744, RTip{}, RTip{}}}, RNode{4752, 4784, RTip{}, RNode{4786, 4789, RTip{}, RTip{}}}}

def t42_1920() -> RT:
  RNode{4808, 4822, RNode{4800, 4800, RTip{}, RNode{4802, 4805, RTip{}, RTip{}}}, RNode{4824, 4880, RTip{}, RNode{4882, 4885, RTip{}, RTip{}}}}

def t42_1921() -> RT:
  RNode{5112, 5117, RNode{4992, 5007, RTip{}, RNode{5024, 5109, RTip{}, RTip{}}}, RNode{5121, 5740, RTip{}, RNode{5743, 5759, RTip{}, RTip{}}}}

def t42_1922() -> RT:
  RNode{5888, 5907, RNode{5792, 5866, RTip{}, RNode{5870, 5880, RTip{}, RTip{}}}, RNode{5919, 5939, RTip{}, RNode{5952, 5971, RTip{}, RTip{}}}}

def t42_1923() -> RT:
  RNode{6016, 6067, RNode{5998, 6000, RTip{}, RNode{6002, 6003, RTip{}, RTip{}}}, RNode{6070, 6088, RTip{}, RNode{6103, 6103, RTip{}, RTip{}}}}

def t42_1924() -> RT:
  RNode{6320, 6389, RNode{6176, 6264, RTip{}, RNode{6272, 6314, RTip{}, RTip{}}}, RNode{6400, 6430, RTip{}, RNode{6432, 6443, RTip{}, RTip{}}}}

def t42_1925() -> RT:
  RNode{6528, 6571, RNode{6480, 6509, RTip{}, RNode{6512, 6516, RTip{}, RTip{}}}, RNode{6576, 6601, RTip{}, RNode{6656, 6683, RTip{}, RTip{}}}}

def t42_1926() -> RT:
  RNode{6847, 6848, RNode{6753, 6772, RTip{}, RNode{6823, 6823, RTip{}, RTip{}}}, RNode{6860, 6862, RTip{}, RNode{6912, 6963, RTip{}, RTip{}}}}

def t42_1927() -> RT:
  RNode{7084, 7087, RNode{6981, 6988, RTip{}, RNode{7040, 7081, RTip{}, RTip{}}}, RNode{7098, 7141, RTip{}, RNode{7143, 7153, RTip{}, RTip{}}}}

def t42_1928() -> RT:
  RNode{7296, 7306, RNode{7245, 7247, RTip{}, RNode{7258, 7293, RTip{}, RTip{}}}, RNode{7312, 7354, RTip{}, RNode{7357, 7359, RTip{}, RTip{}}}}

def t42_1929() -> RT:
  RNode{7418, 7418, RNode{7406, 7411, RTip{}, RNode{7413, 7414, RTip{}, RTip{}}}, RNode{7424, 7615, RTip{}, RNode{7635, 7668, RTip{}, RTip{}}}}

def t42_1930() -> RT:
  RNode{8008, 8013, RNode{7960, 7965, RTip{}, RNode{7968, 8005, RTip{}, RTip{}}}, RNode{8016, 8023, RTip{}, RNode{8025, 8025, RTip{}, RTip{}}}}

def t42_1914() -> RT:
  RNode{5984, 5996, RNode{4696, 4696, RNode{4096, 4150, RNode{3840, 3840, t42_1915(), t42_1916()}, RNode{4295, 4295, t42_1917(), t42_1918()}}, RNode{4888, 4954, RNode{4792, 4798, t42_1919(), t42_1920()}, RNode{5761, 5786, t42_1921(), t42_1922()}}}, RNode{6965, 6979, RNode{6448, 6456, RNode{6108, 6108, t42_1923(), t42_1924()}, RNode{6688, 6750, t42_1925(), t42_1926()}}, RNode{7401, 7404, RNode{7168, 7222, t42_1927(), t42_1928()}, RNode{7680, 7957, t42_1929(), t42_1930()}}}}

def t42_1932() -> RT:
  RNode{8031, 8061, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8064, 8116, RTip{}, RNode{8118, 8124, RTip{}, RTip{}}}}

def t42_1933() -> RT:
  RNode{8144, 8147, RNode{8130, 8132, RTip{}, RNode{8134, 8140, RTip{}, RTip{}}}, RNode{8150, 8155, RTip{}, RNode{8160, 8172, RTip{}, RTip{}}}}

def t42_1934() -> RT:
  RNode{8319, 8319, RNode{8182, 8188, RTip{}, RNode{8305, 8305, RTip{}, RTip{}}}, RNode{8336, 8348, RTip{}, RNode{8450, 8450, RTip{}, RTip{}}}}

def t42_1935() -> RT:
  RNode{8473, 8477, RNode{8458, 8467, RTip{}, RNode{8469, 8469, RTip{}, RTip{}}}, RNode{8484, 8484, RTip{}, RNode{8486, 8486, RTip{}, RTip{}}}}

def t42_1936() -> RT:
  RNode{8508, 8511, RNode{8490, 8493, RTip{}, RNode{8495, 8505, RTip{}, RTip{}}}, RNode{8517, 8521, RTip{}, RNode{8526, 8526, RTip{}, RTip{}}}}

def t42_1937() -> RT:
  RNode{11499, 11502, RNode{9398, 9449, RTip{}, RNode{11264, 11492, RTip{}, RTip{}}}, RNode{11506, 11507, RTip{}, RNode{11520, 11557, RTip{}, RTip{}}}}

def t42_1938() -> RT:
  RNode{11631, 11631, RNode{11565, 11565, RTip{}, RNode{11568, 11623, RTip{}, RTip{}}}, RNode{11648, 11670, RTip{}, RNode{11680, 11686, RTip{}, RTip{}}}}

def t42_1939() -> RT:
  RNode{11712, 11718, RNode{11696, 11702, RTip{}, RNode{11704, 11710, RTip{}, RTip{}}}, RNode{11720, 11726, RTip{}, RNode{11728, 11734, RTip{}, RTip{}}}}

def t42_1940() -> RT:
  RNode{12293, 12295, RNode{11744, 11775, RTip{}, RNode{11823, 11823, RTip{}, RTip{}}}, RNode{12321, 12329, RTip{}, RNode{12337, 12341, RTip{}, RTip{}}}}

def t42_1941() -> RT:
  RNode{12449, 12538, RNode{12353, 12438, RTip{}, RNode{12445, 12447, RTip{}, RTip{}}}, RNode{12540, 12543, RTip{}, RNode{12549, 12591, RTip{}, RTip{}}}}

def t42_1942() -> RT:
  RNode{13312, 19903, RNode{12704, 12735, RTip{}, RNode{12784, 12799, RTip{}, RTip{}}}, RNode{19968, 42124, RTip{}, RNode{42192, 42237, RTip{}, RTip{}}}}

def t42_1943() -> RT:
  RNode{42560, 42606, RNode{42512, 42527, RTip{}, RNode{42538, 42539, RTip{}, RTip{}}}, RNode{42612, 42619, RTip{}, RNode{42623, 42735, RTip{}, RTip{}}}}

def t42_1944() -> RT:
  RNode{42960, 42961, RNode{42786, 42888, RTip{}, RNode{42891, 42957, RTip{}, RTip{}}}, RNode{42963, 42963, RTip{}, RNode{42965, 42972, RTip{}, RTip{}}}}

def t42_1945() -> RT:
  RNode{43136, 43203, RNode{43015, 43047, RTip{}, RNode{43072, 43123, RTip{}, RTip{}}}, RNode{43205, 43205, RTip{}, RNode{43250, 43255, RTip{}, RTip{}}}}

def t42_1946() -> RT:
  RNode{43312, 43346, RNode{43261, 43263, RTip{}, RNode{43274, 43306, RTip{}, RTip{}}}, RNode{43360, 43388, RTip{}, RNode{43392, 43442, RTip{}, RTip{}}}}

def t42_1947() -> RT:
  RNode{43514, 43518, RNode{43471, 43471, RTip{}, RNode{43488, 43503, RTip{}, RTip{}}}, RNode{43520, 43574, RTip{}, RNode{43584, 43597, RTip{}, RTip{}}}}

def t42_1931() -> RT:
  RNode{11736, 11742, RNode{8488, 8488, RNode{8178, 8180, RNode{8126, 8126, t42_1932(), t42_1933()}, RNode{8455, 8455, t42_1934(), t42_1935()}}, RNode{11559, 11559, RNode{8544, 8584, t42_1936(), t42_1937()}, RNode{11688, 11694, t42_1938(), t42_1939()}}}, RNode{42775, 42783, RNode{12593, 12686, RNode{12344, 12348, t42_1940(), t42_1941()}, RNode{42240, 42508, t42_1942(), t42_1943()}}, RNode{43259, 43259, RNode{42994, 43013, t42_1944(), t42_1945()}, RNode{43444, 43455, t42_1946(), t42_1947()}}}}

def t42_1949() -> RT:
  RNode{43712, 43712, RNode{43642, 43710, RTip{}, RTip{}}, RNode{43714, 43714, RTip{}, RNode{43739, 43741, RTip{}, RTip{}}}}

def t42_1950() -> RT:
  RNode{43785, 43790, RNode{43762, 43765, RTip{}, RNode{43777, 43782, RTip{}, RTip{}}}, RNode{43793, 43798, RTip{}, RNode{43808, 43814, RTip{}, RTip{}}}}

def t42_1951() -> RT:
  RNode{43888, 44010, RNode{43824, 43866, RTip{}, RNode{43868, 43881, RTip{}, RTip{}}}, RNode{44032, 55203, RTip{}, RNode{55216, 55238, RTip{}, RTip{}}}}

def t42_1952() -> RT:
  RNode{64256, 64262, RNode{63744, 64109, RTip{}, RNode{64112, 64217, RTip{}, RTip{}}}, RNode{64275, 64279, RTip{}, RNode{64285, 64296, RTip{}, RTip{}}}}

def t42_1953() -> RT:
  RNode{64320, 64321, RNode{64312, 64316, RTip{}, RNode{64318, 64318, RTip{}, RTip{}}}, RNode{64323, 64324, RTip{}, RNode{64326, 64433, RTip{}, RTip{}}}}

def t42_1954() -> RT:
  RNode{65008, 65019, RNode{64848, 64911, RTip{}, RNode{64914, 64967, RTip{}, RTip{}}}, RNode{65136, 65140, RTip{}, RNode{65142, 65276, RTip{}, RTip{}}}}

def t42_1955() -> RT:
  RNode{65474, 65479, RNode{65345, 65370, RTip{}, RNode{65382, 65470, RTip{}, RTip{}}}, RNode{65482, 65487, RTip{}, RNode{65490, 65495, RTip{}, RTip{}}}}

def t42_1956() -> RT:
  RNode{65576, 65594, RNode{65536, 65547, RTip{}, RNode{65549, 65574, RTip{}, RTip{}}}, RNode{65596, 65597, RTip{}, RNode{65599, 65613, RTip{}, RTip{}}}}

def t42_1957() -> RT:
  RNode{65856, 65908, RNode{65664, 65786, RTip{}, RTip{}}, RNode{66176, 66204, RTip{}, RNode{66208, 66256, RTip{}, RTip{}}}}

def t42_1958() -> RT:
  RNode{66432, 66461, RNode{66349, 66378, RTip{}, RNode{66384, 66426, RTip{}, RTip{}}}, RNode{66464, 66499, RTip{}, RNode{66504, 66511, RTip{}, RTip{}}}}

def t42_1959() -> RT:
  RNode{66776, 66811, RNode{66560, 66717, RTip{}, RNode{66736, 66771, RTip{}, RTip{}}}, RNode{66816, 66855, RTip{}, RNode{66864, 66915, RTip{}, RTip{}}}}

def t42_1960() -> RT:
  RNode{66964, 66965, RNode{66940, 66954, RTip{}, RNode{66956, 66962, RTip{}, RTip{}}}, RNode{66967, 66977, RTip{}, RNode{66979, 66993, RTip{}, RTip{}}}}

def t42_1961() -> RT:
  RNode{67072, 67382, RNode{67003, 67004, RTip{}, RNode{67008, 67059, RTip{}, RTip{}}}, RNode{67392, 67413, RTip{}, RNode{67424, 67431, RTip{}, RTip{}}}}

def t42_1962() -> RT:
  RNode{67584, 67589, RNode{67463, 67504, RTip{}, RNode{67506, 67514, RTip{}, RTip{}}}, RNode{67592, 67592, RTip{}, RNode{67594, 67637, RTip{}, RTip{}}}}

def t42_1963() -> RT:
  RNode{67680, 67702, RNode{67644, 67644, RTip{}, RNode{67647, 67669, RTip{}, RTip{}}}, RNode{67712, 67742, RTip{}, RNode{67808, 67826, RTip{}, RTip{}}}}

def t42_1964() -> RT:
  RNode{67968, 68023, RNode{67840, 67861, RTip{}, RNode{67872, 67897, RTip{}, RTip{}}}, RNode{68030, 68031, RTip{}, RNode{68096, 68099, RTip{}, RTip{}}}}

def t42_1948() -> RT:
  RNode{65616, 65629, RNode{64298, 64310, RNode{43816, 43822, RNode{43744, 43759, t42_1949(), t42_1950()}, RNode{55243, 55291, t42_1951(), t42_1952()}}, RNode{65313, 65338, RNode{64467, 64829, t42_1953(), t42_1954()}, RNode{65498, 65500, t42_1955(), t42_1956()}}}, RNode{66995, 67001, RNode{66513, 66517, RNode{66304, 66335, t42_1957(), t42_1958()}, RNode{66928, 66938, t42_1959(), t42_1960()}}, RNode{67639, 67640, RNode{67456, 67461, t42_1961(), t42_1962()}, RNode{67828, 67829, t42_1963(), t42_1964()}}}}

def t42_1966() -> RT:
  RNode{68117, 68119, RNode{68108, 68115, RTip{}, RTip{}}, RNode{68121, 68149, RTip{}, RNode{68192, 68220, RTip{}, RTip{}}}}

def t42_1967() -> RT:
  RNode{68352, 68405, RNode{68288, 68295, RTip{}, RNode{68297, 68324, RTip{}, RTip{}}}, RNode{68416, 68437, RTip{}, RNode{68448, 68466, RTip{}, RTip{}}}}

def t42_1968() -> RT:
  RNode{68800, 68850, RNode{68608, 68680, RTip{}, RNode{68736, 68786, RTip{}, RTip{}}}, RNode{68864, 68903, RTip{}, RNode{68938, 68965, RTip{}, RTip{}}}}

def t42_1969() -> RT:
  RNode{69291, 69292, RNode{68975, 68997, RTip{}, RNode{69248, 69289, RTip{}, RTip{}}}, RNode{69296, 69297, RTip{}, RNode{69314, 69316, RTip{}, RTip{}}}}

def t42_1970() -> RT:
  RNode{69424, 69445, RNode{69376, 69404, RTip{}, RNode{69415, 69415, RTip{}, RTip{}}}, RNode{69488, 69505, RTip{}, RNode{69552, 69572, RTip{}, RTip{}}}}

def t42_1971() -> RT:
  RNode{69760, 69816, RNode{69632, 69701, RTip{}, RNode{69745, 69749, RTip{}, RTip{}}}, RNode{69826, 69826, RTip{}, RNode{69840, 69864, RTip{}, RTip{}}}}

def t42_1972() -> RT:
  RNode{70006, 70006, RNode{69956, 69959, RTip{}, RNode{69968, 70002, RTip{}, RTip{}}}, RNode{70016, 70079, RTip{}, RNode{70081, 70084, RTip{}, RTip{}}}}

def t42_1973() -> RT:
  RNode{70144, 70161, RNode{70106, 70106, RTip{}, RNode{70108, 70108, RTip{}, RTip{}}}, RNode{70163, 70196, RTip{}, RNode{70199, 70199, RTip{}, RTip{}}}}

def t42_1974() -> RT:
  RNode{70282, 70285, RNode{70272, 70278, RTip{}, RNode{70280, 70280, RTip{}, RTip{}}}, RNode{70287, 70301, RTip{}, RNode{70303, 70312, RTip{}, RTip{}}}}

def t42_1975() -> RT:
  RNode{70415, 70416, RNode{70400, 70403, RTip{}, RNode{70405, 70412, RTip{}, RTip{}}}, RNode{70419, 70440, RTip{}, RNode{70442, 70448, RTip{}, RTip{}}}}

def t42_1976() -> RT:
  RNode{70471, 70472, RNode{70453, 70457, RTip{}, RNode{70461, 70468, RTip{}, RTip{}}}, RNode{70475, 70476, RTip{}, RNode{70480, 70480, RTip{}, RTip{}}}}

def t42_1977() -> RT:
  RNode{70539, 70539, RNode{70493, 70499, RTip{}, RNode{70528, 70537, RTip{}, RTip{}}}, RNode{70542, 70542, RTip{}, RNode{70544, 70581, RTip{}, RTip{}}}}

def t42_1978() -> RT:
  RNode{70599, 70602, RNode{70594, 70594, RTip{}, RNode{70597, 70597, RTip{}, RTip{}}}, RNode{70604, 70605, RTip{}, RNode{70609, 70609, RTip{}, RTip{}}}}

def t42_1979() -> RT:
  RNode{70727, 70730, RNode{70656, 70721, RTip{}, RNode{70723, 70725, RTip{}, RTip{}}}, RNode{70751, 70753, RTip{}, RNode{70784, 70849, RTip{}, RTip{}}}}

def t42_1980() -> RT:
  RNode{71096, 71102, RNode{70855, 70855, RTip{}, RNode{71040, 71093, RTip{}, RTip{}}}, RNode{71128, 71133, RTip{}, RNode{71168, 71230, RTip{}, RTip{}}}}

def t42_1981() -> RT:
  RNode{71352, 71352, RNode{71236, 71236, RTip{}, RNode{71296, 71349, RTip{}, RTip{}}}, RNode{71424, 71450, RTip{}, RNode{71453, 71466, RTip{}, RTip{}}}}

def t42_1965() -> RT:
  RNode{70206, 70209, RNode{69372, 69372, RNode{68480, 68497, RNode{68224, 68252, t42_1966(), t42_1967()}, RNode{68969, 68969, t42_1968(), t42_1969()}}, RNode{69888, 69938, RNode{69600, 69622, t42_1970(), t42_1971()}, RNode{70094, 70095, t42_1972(), t42_1973()}}}, RNode{70583, 70592, RNode{70450, 70451, RNode{70320, 70376, t42_1974(), t42_1975()}, RNode{70487, 70487, t42_1976(), t42_1977()}}, RNode{70852, 70853, RNode{70611, 70611, t42_1978(), t42_1979()}, RNode{71232, 71232, t42_1980(), t42_1981()}}}}

def t42_1983() -> RT:
  RNode{71840, 71903, RNode{71680, 71736, RTip{}, RTip{}}, RNode{71935, 71942, RTip{}, RNode{71945, 71945, RTip{}, RTip{}}}}

def t42_1984() -> RT:
  RNode{71991, 71992, RNode{71957, 71958, RTip{}, RNode{71960, 71989, RTip{}, RTip{}}}, RNode{71995, 71996, RTip{}, RNode{71999, 72002, RTip{}, RTip{}}}}

def t42_1985() -> RT:
  RNode{72161, 72161, RNode{72106, 72151, RTip{}, RNode{72154, 72159, RTip{}, RTip{}}}, RNode{72163, 72164, RTip{}, RNode{72192, 72242, RTip{}, RTip{}}}}

def t42_1986() -> RT:
  RNode{72368, 72440, RNode{72272, 72343, RTip{}, RNode{72349, 72349, RTip{}, RTip{}}}, RNode{72640, 72672, RTip{}, RNode{72704, 72712, RTip{}, RTip{}}}}

def t42_1987() -> RT:
  RNode{72818, 72847, RNode{72760, 72766, RTip{}, RNode{72768, 72768, RTip{}, RTip{}}}, RNode{72850, 72871, RTip{}, RNode{72873, 72886, RTip{}, RTip{}}}}

def t42_1988() -> RT:
  RNode{73018, 73018, RNode{72968, 72969, RTip{}, RNode{72971, 73014, RTip{}, RTip{}}}, RNode{73020, 73021, RTip{}, RNode{73023, 73025, RTip{}, RTip{}}}}

def t42_1989() -> RT:
  RNode{73063, 73064, RNode{73030, 73031, RTip{}, RNode{73056, 73061, RTip{}, RTip{}}}, RNode{73066, 73102, RTip{}, RNode{73104, 73105, RTip{}, RTip{}}}}

def t42_1990() -> RT:
  RNode{73472, 73488, RNode{73112, 73112, RTip{}, RNode{73440, 73462, RTip{}, RTip{}}}, RNode{73490, 73530, RTip{}, RNode{73534, 73536, RTip{}, RTip{}}}}

def t42_1991() -> RT:
  RNode{74880, 75075, RNode{73728, 74649, RTip{}, RNode{74752, 74862, RTip{}, RTip{}}}, RNode{77712, 77808, RTip{}, RNode{77824, 78895, RTip{}, RTip{}}}}

def t42_1992() -> RT:
  RNode{90368, 90414, RNode{78944, 82938, RTip{}, RNode{82944, 83526, RTip{}, RTip{}}}, RNode{92160, 92728, RTip{}, RNode{92736, 92766, RTip{}, RTip{}}}}

def t42_1993() -> RT:
  RNode{92992, 92995, RNode{92880, 92909, RTip{}, RNode{92928, 92975, RTip{}, RTip{}}}, RNode{93027, 93047, RTip{}, RNode{93053, 93071, RTip{}, RTip{}}}}

def t42_1994() -> RT:
  RNode{94031, 94087, RNode{93760, 93823, RTip{}, RNode{93952, 94026, RTip{}, RTip{}}}, RNode{94095, 94111, RTip{}, RNode{94176, 94177, RTip{}, RTip{}}}}

def t42_1995() -> RT:
  RNode{100352, 101589, RNode{94192, 94193, RTip{}, RNode{94208, 100343, RTip{}, RTip{}}}, RNode{101631, 101640, RTip{}, RNode{110576, 110579, RTip{}, RTip{}}}}

def t42_1996() -> RT:
  RNode{110898, 110898, RNode{110589, 110590, RTip{}, RNode{110592, 110882, RTip{}, RTip{}}}, RNode{110928, 110930, RTip{}, RNode{110933, 110933, RTip{}, RTip{}}}}

def t42_1997() -> RT:
  RNode{113776, 113788, RNode{110960, 111355, RTip{}, RNode{113664, 113770, RTip{}, RTip{}}}, RNode{113792, 113800, RTip{}, RNode{113808, 113817, RTip{}, RTip{}}}}

def t42_1998() -> RT:
  RNode{119966, 119967, RNode{119808, 119892, RTip{}, RNode{119894, 119964, RTip{}, RTip{}}}, RNode{119970, 119970, RTip{}, RNode{119973, 119974, RTip{}, RTip{}}}}

def t42_1982() -> RT:
  RNode{73648, 73648, RNode{72714, 72758, RNode{72096, 72103, RNode{71948, 71955, t42_1983(), t42_1984()}, RNode{72245, 72254, t42_1985(), t42_1986()}}, RNode{73027, 73027, RNode{72960, 72966, t42_1987(), t42_1988()}, RNode{73107, 73110, t42_1989(), t42_1990()}}}, RNode{94179, 94179, RNode{92784, 92862, RNode{78913, 78918, t42_1991(), t42_1992()}, RNode{93504, 93548, t42_1993(), t42_1994()}}, RNode{110948, 110951, RNode{110581, 110587, t42_1995(), t42_1996()}, RNode{113822, 113822, t42_1997(), t42_1998()}}}}

def t42_2000() -> RT:
  RNode{119995, 119995, RNode{119982, 119993, RTip{}, RTip{}}, RNode{119997, 120003, RTip{}, RNode{120005, 120069, RTip{}, RTip{}}}}

def t42_2001() -> RT:
  RNode{120094, 120121, RNode{120077, 120084, RTip{}, RNode{120086, 120092, RTip{}, RTip{}}}, RNode{120123, 120126, RTip{}, RNode{120128, 120132, RTip{}, RTip{}}}}

def t42_2002() -> RT:
  RNode{120488, 120512, RNode{120138, 120144, RTip{}, RNode{120146, 120485, RTip{}, RTip{}}}, RNode{120514, 120538, RTip{}, RNode{120540, 120570, RTip{}, RTip{}}}}

def t42_2003() -> RT:
  RNode{120656, 120686, RNode{120598, 120628, RTip{}, RNode{120630, 120654, RTip{}, RTip{}}}, RNode{120688, 120712, RTip{}, RNode{120714, 120744, RTip{}, RTip{}}}}

def t42_2004() -> RT:
  RNode{122661, 122666, RNode{120772, 120779, RTip{}, RNode{122624, 122654, RTip{}, RTip{}}}, RNode{122880, 122886, RTip{}, RNode{122888, 122904, RTip{}, RTip{}}}}

def t42_2005() -> RT:
  RNode{122928, 122989, RNode{122915, 122916, RTip{}, RNode{122918, 122922, RTip{}, RTip{}}}, RNode{123023, 123023, RTip{}, RNode{123136, 123180, RTip{}, RTip{}}}}

def t42_2006() -> RT:
  RNode{123584, 123627, RNode{123214, 123214, RTip{}, RNode{123536, 123565, RTip{}, RTip{}}}, RNode{124112, 124139, RTip{}, RNode{124368, 124397, RTip{}, RTip{}}}}

def t42_2007() -> RT:
  RNode{124909, 124910, RNode{124896, 124902, RTip{}, RNode{124904, 124907, RTip{}, RTip{}}}, RNode{124912, 124926, RTip{}, RNode{124928, 125124, RTip{}, RTip{}}}}

def t42_2008() -> RT:
  RNode{126464, 126467, RNode{125255, 125255, RTip{}, RNode{125259, 125259, RTip{}, RTip{}}}, RNode{126469, 126495, RTip{}, RNode{126497, 126498, RTip{}, RTip{}}}}

def t42_2009() -> RT:
  RNode{126516, 126519, RNode{126503, 126503, RTip{}, RNode{126505, 126514, RTip{}, RTip{}}}, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}}

def t42_2010() -> RT:
  RNode{126539, 126539, RNode{126535, 126535, RTip{}, RNode{126537, 126537, RTip{}, RTip{}}}, RNode{126541, 126543, RTip{}, RNode{126545, 126546, RTip{}, RTip{}}}}

def t42_2011() -> RT:
  RNode{126555, 126555, RNode{126551, 126551, RTip{}, RNode{126553, 126553, RTip{}, RTip{}}}, RNode{126557, 126557, RTip{}, RNode{126559, 126559, RTip{}, RTip{}}}}

def t42_2012() -> RT:
  RNode{126572, 126578, RNode{126564, 126564, RTip{}, RNode{126567, 126570, RTip{}, RTip{}}}, RNode{126580, 126583, RTip{}, RNode{126585, 126588, RTip{}, RTip{}}}}

def t42_2013() -> RT:
  RNode{126625, 126627, RNode{126592, 126601, RTip{}, RNode{126603, 126619, RTip{}, RTip{}}}, RNode{126629, 126633, RTip{}, RNode{126635, 126651, RTip{}, RTip{}}}}

def t42_2014() -> RT:
  RNode{131072, 173791, RNode{127312, 127337, RTip{}, RNode{127344, 127369, RTip{}, RTip{}}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t42_2015() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}}

def t42_1999() -> RT:
  RNode{125184, 125251, RNode{120746, 120770, RNode{120134, 120134, RNode{120071, 120074, t42_2000(), t42_2001()}, RNode{120572, 120596, t42_2002(), t42_2003()}}, RNode{123191, 123197, RNode{122907, 122913, t42_2004(), t42_2005()}, RNode{124400, 124400, t42_2006(), t42_2007()}}}, RNode{126561, 126562, RNode{126530, 126530, RNode{126500, 126500, t42_2008(), t42_2009()}, RNode{126548, 126548, t42_2010(), t42_2011()}}, RNode{127280, 127305, RNode{126590, 126590, t42_2012(), t42_2013()}, RNode{178208, 183969, t42_2014(), t42_2015()}}}}

def t42() -> RT:
  RNode{43616, 43638, RNode{3771, 3773, RNode{2689, 2691, t42_1880(), t42_1897()}, RNode{8027, 8027, t42_1914(), t42_1931()}}, RNode{71488, 71494, RNode{68101, 68102, t42_1948(), t42_1965()}, RNode{119977, 119980, t42_1982(), t42_1999()}}}

def up_42(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t42(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t42(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t42(), True{}, RTip{}, RTip{}}

# \p{White_Space}: 10 ranges
def t43_2016() -> RT:
  RNode{160, 160, RTip{}, RTip{}}

def t43_2017() -> RT:
  RNode{8232, 8233, RTip{}, RTip{}}

def t43_2018() -> RT:
  RNode{12288, 12288, RTip{}, RTip{}}

def t43() -> RT:
  RNode{5760, 5760, RNode{32, 32, RNode{9, 13, RTip{}, RTip{}}, RNode{133, 133, RTip{}, t43_2016()}}, RNode{8239, 8239, RNode{8192, 8202, RTip{}, t43_2017()}, RNode{8287, 8287, RTip{}, t43_2018()}}}

def up_43(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t43(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t43(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t43(), True{}, RTip{}, RTip{}}

# \p{Uppercase}: 656 ranges
def t44_2020() -> RT:
  RNode{192, 214, RNode{65, 90, RTip{}, RTip{}}, RNode{216, 222, RTip{}, RNode{256, 256, RTip{}, RTip{}}}}

def t44_2021() -> RT:
  RNode{262, 262, RNode{260, 260, RTip{}, RTip{}}, RNode{264, 264, RTip{}, RNode{266, 266, RTip{}, RTip{}}}}

def t44_2022() -> RT:
  RNode{272, 272, RNode{270, 270, RTip{}, RTip{}}, RNode{274, 274, RTip{}, RNode{276, 276, RTip{}, RTip{}}}}

def t44_2023() -> RT:
  RNode{282, 282, RNode{280, 280, RTip{}, RTip{}}, RNode{284, 284, RTip{}, RNode{286, 286, RTip{}, RTip{}}}}

def t44_2024() -> RT:
  RNode{292, 292, RNode{290, 290, RTip{}, RTip{}}, RNode{294, 294, RTip{}, RNode{296, 296, RTip{}, RTip{}}}}

def t44_2025() -> RT:
  RNode{302, 302, RNode{300, 300, RTip{}, RTip{}}, RNode{304, 304, RTip{}, RNode{306, 306, RTip{}, RTip{}}}}

def t44_2026() -> RT:
  RNode{313, 313, RNode{310, 310, RTip{}, RTip{}}, RNode{315, 315, RTip{}, RNode{317, 317, RTip{}, RTip{}}}}

def t44_2027() -> RT:
  RNode{325, 325, RNode{321, 321, RTip{}, RNode{323, 323, RTip{}, RTip{}}}, RNode{327, 327, RTip{}, RNode{330, 330, RTip{}, RTip{}}}}

def t44_2028() -> RT:
  RNode{336, 336, RNode{334, 334, RTip{}, RTip{}}, RNode{338, 338, RTip{}, RNode{340, 340, RTip{}, RTip{}}}}

def t44_2029() -> RT:
  RNode{346, 346, RNode{344, 344, RTip{}, RTip{}}, RNode{348, 348, RTip{}, RNode{350, 350, RTip{}, RTip{}}}}

def t44_2030() -> RT:
  RNode{356, 356, RNode{354, 354, RTip{}, RTip{}}, RNode{358, 358, RTip{}, RNode{360, 360, RTip{}, RTip{}}}}

def t44_2031() -> RT:
  RNode{366, 366, RNode{364, 364, RTip{}, RTip{}}, RNode{368, 368, RTip{}, RNode{370, 370, RTip{}, RTip{}}}}

def t44_2032() -> RT:
  RNode{376, 377, RNode{374, 374, RTip{}, RTip{}}, RNode{379, 379, RTip{}, RNode{381, 381, RTip{}, RTip{}}}}

def t44_2033() -> RT:
  RNode{390, 391, RNode{388, 388, RTip{}, RTip{}}, RNode{393, 395, RTip{}, RNode{398, 401, RTip{}, RTip{}}}}

def t44_2034() -> RT:
  RNode{412, 413, RNode{406, 408, RTip{}, RTip{}}, RNode{415, 416, RTip{}, RNode{418, 418, RTip{}, RTip{}}}}

def t44_2035() -> RT:
  RNode{428, 428, RNode{422, 423, RTip{}, RNode{425, 425, RTip{}, RTip{}}}, RNode{430, 431, RTip{}, RNode{433, 435, RTip{}, RTip{}}}}

def t44_2019() -> RT:
  RNode{332, 332, RNode{288, 288, RNode{268, 268, RNode{258, 258, t44_2020(), t44_2021()}, RNode{278, 278, t44_2022(), t44_2023()}}, RNode{308, 308, RNode{298, 298, t44_2024(), t44_2025()}, RNode{319, 319, t44_2026(), t44_2027()}}}, RNode{372, 372, RNode{352, 352, RNode{342, 342, t44_2028(), t44_2029()}, RNode{362, 362, t44_2030(), t44_2031()}}, RNode{403, 404, RNode{385, 386, t44_2032(), t44_2033()}, RNode{420, 420, t44_2034(), t44_2035()}}}}

def t44_2037() -> RT:
  RNode{444, 444, RNode{439, 440, RTip{}, RTip{}}, RNode{452, 452, RTip{}, RNode{455, 455, RTip{}, RTip{}}}}

def t44_2038() -> RT:
  RNode{463, 463, RNode{461, 461, RTip{}, RTip{}}, RNode{465, 465, RTip{}, RNode{467, 467, RTip{}, RTip{}}}}

def t44_2039() -> RT:
  RNode{473, 473, RNode{471, 471, RTip{}, RTip{}}, RNode{475, 475, RTip{}, RNode{478, 478, RTip{}, RTip{}}}}

def t44_2040() -> RT:
  RNode{484, 484, RNode{482, 482, RTip{}, RTip{}}, RNode{486, 486, RTip{}, RNode{488, 488, RTip{}, RTip{}}}}

def t44_2041() -> RT:
  RNode{494, 494, RNode{492, 492, RTip{}, RTip{}}, RNode{497, 497, RTip{}, RNode{500, 500, RTip{}, RTip{}}}}

def t44_2042() -> RT:
  RNode{508, 508, RNode{506, 506, RTip{}, RTip{}}, RNode{510, 510, RTip{}, RNode{512, 512, RTip{}, RTip{}}}}

def t44_2043() -> RT:
  RNode{518, 518, RNode{516, 516, RTip{}, RTip{}}, RNode{520, 520, RTip{}, RNode{522, 522, RTip{}, RTip{}}}}

def t44_2044() -> RT:
  RNode{530, 530, RNode{526, 526, RTip{}, RNode{528, 528, RTip{}, RTip{}}}, RNode{532, 532, RTip{}, RNode{534, 534, RTip{}, RTip{}}}}

def t44_2045() -> RT:
  RNode{540, 540, RNode{538, 538, RTip{}, RTip{}}, RNode{542, 542, RTip{}, RNode{544, 544, RTip{}, RTip{}}}}

def t44_2046() -> RT:
  RNode{550, 550, RNode{548, 548, RTip{}, RTip{}}, RNode{552, 552, RTip{}, RNode{554, 554, RTip{}, RTip{}}}}

def t44_2047() -> RT:
  RNode{560, 560, RNode{558, 558, RTip{}, RTip{}}, RNode{562, 562, RTip{}, RNode{570, 571, RTip{}, RTip{}}}}

def t44_2048() -> RT:
  RNode{579, 582, RNode{577, 577, RTip{}, RTip{}}, RNode{584, 584, RTip{}, RNode{586, 586, RTip{}, RTip{}}}}

def t44_2049() -> RT:
  RNode{880, 880, RNode{590, 590, RTip{}, RTip{}}, RNode{882, 882, RTip{}, RNode{886, 886, RTip{}, RTip{}}}}

def t44_2050() -> RT:
  RNode{904, 906, RNode{902, 902, RTip{}, RTip{}}, RNode{908, 908, RTip{}, RNode{910, 911, RTip{}, RTip{}}}}

def t44_2051() -> RT:
  RNode{975, 975, RNode{931, 939, RTip{}, RTip{}}, RNode{978, 980, RTip{}, RNode{984, 984, RTip{}, RTip{}}}}

def t44_2052() -> RT:
  RNode{992, 992, RNode{988, 988, RTip{}, RNode{990, 990, RTip{}, RTip{}}}, RNode{994, 994, RTip{}, RNode{996, 996, RTip{}, RTip{}}}}

def t44_2036() -> RT:
  RNode{536, 536, RNode{490, 490, RNode{469, 469, RNode{458, 458, t44_2037(), t44_2038()}, RNode{480, 480, t44_2039(), t44_2040()}}, RNode{514, 514, RNode{502, 504, t44_2041(), t44_2042()}, RNode{524, 524, t44_2043(), t44_2044()}}}, RNode{588, 588, RNode{556, 556, RNode{546, 546, t44_2045(), t44_2046()}, RNode{573, 574, t44_2047(), t44_2048()}}, RNode{913, 929, RNode{895, 895, t44_2049(), t44_2050()}, RNode{986, 986, t44_2051(), t44_2052()}}}}

def t44_2054() -> RT:
  RNode{1002, 1002, RNode{1000, 1000, RTip{}, RTip{}}, RNode{1004, 1004, RTip{}, RNode{1006, 1006, RTip{}, RTip{}}}}

def t44_2055() -> RT:
  RNode{1017, 1018, RNode{1015, 1015, RTip{}, RTip{}}, RNode{1021, 1071, RTip{}, RNode{1120, 1120, RTip{}, RTip{}}}}

def t44_2056() -> RT:
  RNode{1126, 1126, RNode{1124, 1124, RTip{}, RTip{}}, RNode{1128, 1128, RTip{}, RNode{1130, 1130, RTip{}, RTip{}}}}

def t44_2057() -> RT:
  RNode{1136, 1136, RNode{1134, 1134, RTip{}, RTip{}}, RNode{1138, 1138, RTip{}, RNode{1140, 1140, RTip{}, RTip{}}}}

def t44_2058() -> RT:
  RNode{1146, 1146, RNode{1144, 1144, RTip{}, RTip{}}, RNode{1148, 1148, RTip{}, RNode{1150, 1150, RTip{}, RTip{}}}}

def t44_2059() -> RT:
  RNode{1164, 1164, RNode{1162, 1162, RTip{}, RTip{}}, RNode{1166, 1166, RTip{}, RNode{1168, 1168, RTip{}, RTip{}}}}

def t44_2060() -> RT:
  RNode{1174, 1174, RNode{1172, 1172, RTip{}, RTip{}}, RNode{1176, 1176, RTip{}, RNode{1178, 1178, RTip{}, RTip{}}}}

def t44_2061() -> RT:
  RNode{1186, 1186, RNode{1182, 1182, RTip{}, RNode{1184, 1184, RTip{}, RTip{}}}, RNode{1188, 1188, RTip{}, RNode{1190, 1190, RTip{}, RTip{}}}}

def t44_2062() -> RT:
  RNode{1196, 1196, RNode{1194, 1194, RTip{}, RTip{}}, RNode{1198, 1198, RTip{}, RNode{1200, 1200, RTip{}, RTip{}}}}

def t44_2063() -> RT:
  RNode{1206, 1206, RNode{1204, 1204, RTip{}, RTip{}}, RNode{1208, 1208, RTip{}, RNode{1210, 1210, RTip{}, RTip{}}}}

def t44_2064() -> RT:
  RNode{1216, 1217, RNode{1214, 1214, RTip{}, RTip{}}, RNode{1219, 1219, RTip{}, RNode{1221, 1221, RTip{}, RTip{}}}}

def t44_2065() -> RT:
  RNode{1227, 1227, RNode{1225, 1225, RTip{}, RTip{}}, RNode{1229, 1229, RTip{}, RNode{1232, 1232, RTip{}, RTip{}}}}

def t44_2066() -> RT:
  RNode{1238, 1238, RNode{1236, 1236, RTip{}, RTip{}}, RNode{1240, 1240, RTip{}, RNode{1242, 1242, RTip{}, RTip{}}}}

def t44_2067() -> RT:
  RNode{1248, 1248, RNode{1246, 1246, RTip{}, RTip{}}, RNode{1250, 1250, RTip{}, RNode{1252, 1252, RTip{}, RTip{}}}}

def t44_2068() -> RT:
  RNode{1258, 1258, RNode{1256, 1256, RTip{}, RTip{}}, RNode{1260, 1260, RTip{}, RNode{1262, 1262, RTip{}, RTip{}}}}

def t44_2069() -> RT:
  RNode{1270, 1270, RNode{1266, 1266, RTip{}, RNode{1268, 1268, RTip{}, RTip{}}}, RNode{1272, 1272, RTip{}, RNode{1274, 1274, RTip{}, RTip{}}}}

def t44_2053() -> RT:
  RNode{1192, 1192, RNode{1142, 1142, RNode{1122, 1122, RNode{1012, 1012, t44_2054(), t44_2055()}, RNode{1132, 1132, t44_2056(), t44_2057()}}, RNode{1170, 1170, RNode{1152, 1152, t44_2058(), t44_2059()}, RNode{1180, 1180, t44_2060(), t44_2061()}}}, RNode{1234, 1234, RNode{1212, 1212, RNode{1202, 1202, t44_2062(), t44_2063()}, RNode{1223, 1223, t44_2064(), t44_2065()}}, RNode{1254, 1254, RNode{1244, 1244, t44_2066(), t44_2067()}, RNode{1264, 1264, t44_2068(), t44_2069()}}}}

def t44_2071() -> RT:
  RNode{1280, 1280, RNode{1278, 1278, RTip{}, RTip{}}, RNode{1282, 1282, RTip{}, RNode{1284, 1284, RTip{}, RTip{}}}}

def t44_2072() -> RT:
  RNode{1290, 1290, RNode{1288, 1288, RTip{}, RTip{}}, RNode{1292, 1292, RTip{}, RNode{1294, 1294, RTip{}, RTip{}}}}

def t44_2073() -> RT:
  RNode{1300, 1300, RNode{1298, 1298, RTip{}, RTip{}}, RNode{1302, 1302, RTip{}, RNode{1304, 1304, RTip{}, RTip{}}}}

def t44_2074() -> RT:
  RNode{1310, 1310, RNode{1308, 1308, RTip{}, RTip{}}, RNode{1312, 1312, RTip{}, RNode{1314, 1314, RTip{}, RTip{}}}}

def t44_2075() -> RT:
  RNode{1320, 1320, RNode{1318, 1318, RTip{}, RTip{}}, RNode{1322, 1322, RTip{}, RNode{1324, 1324, RTip{}, RTip{}}}}

def t44_2076() -> RT:
  RNode{4256, 4293, RNode{1329, 1366, RTip{}, RTip{}}, RNode{4295, 4295, RTip{}, RNode{4301, 4301, RTip{}, RTip{}}}}

def t44_2077() -> RT:
  RNode{7312, 7354, RNode{7305, 7305, RTip{}, RTip{}}, RNode{7357, 7359, RTip{}, RNode{7680, 7680, RTip{}, RTip{}}}}

def t44_2078() -> RT:
  RNode{7688, 7688, RNode{7684, 7684, RTip{}, RNode{7686, 7686, RTip{}, RTip{}}}, RNode{7690, 7690, RTip{}, RNode{7692, 7692, RTip{}, RTip{}}}}

def t44_2079() -> RT:
  RNode{7698, 7698, RNode{7696, 7696, RTip{}, RTip{}}, RNode{7700, 7700, RTip{}, RNode{7702, 7702, RTip{}, RTip{}}}}

def t44_2080() -> RT:
  RNode{7708, 7708, RNode{7706, 7706, RTip{}, RTip{}}, RNode{7710, 7710, RTip{}, RNode{7712, 7712, RTip{}, RTip{}}}}

def t44_2081() -> RT:
  RNode{7718, 7718, RNode{7716, 7716, RTip{}, RTip{}}, RNode{7720, 7720, RTip{}, RNode{7722, 7722, RTip{}, RTip{}}}}

def t44_2082() -> RT:
  RNode{7728, 7728, RNode{7726, 7726, RTip{}, RTip{}}, RNode{7730, 7730, RTip{}, RNode{7732, 7732, RTip{}, RTip{}}}}

def t44_2083() -> RT:
  RNode{7738, 7738, RNode{7736, 7736, RTip{}, RTip{}}, RNode{7740, 7740, RTip{}, RNode{7742, 7742, RTip{}, RTip{}}}}

def t44_2084() -> RT:
  RNode{7748, 7748, RNode{7746, 7746, RTip{}, RTip{}}, RNode{7750, 7750, RTip{}, RNode{7752, 7752, RTip{}, RTip{}}}}

def t44_2085() -> RT:
  RNode{7758, 7758, RNode{7756, 7756, RTip{}, RTip{}}, RNode{7760, 7760, RTip{}, RNode{7762, 7762, RTip{}, RTip{}}}}

def t44_2086() -> RT:
  RNode{7770, 7770, RNode{7766, 7766, RTip{}, RNode{7768, 7768, RTip{}, RTip{}}}, RNode{7772, 7772, RTip{}, RNode{7774, 7774, RTip{}, RTip{}}}}

def t44_2070() -> RT:
  RNode{7694, 7694, RNode{1316, 1316, RNode{1296, 1296, RNode{1286, 1286, t44_2071(), t44_2072()}, RNode{1306, 1306, t44_2073(), t44_2074()}}, RNode{5024, 5109, RNode{1326, 1326, t44_2075(), t44_2076()}, RNode{7682, 7682, t44_2077(), t44_2078()}}}, RNode{7734, 7734, RNode{7714, 7714, RNode{7704, 7704, t44_2079(), t44_2080()}, RNode{7724, 7724, t44_2081(), t44_2082()}}, RNode{7754, 7754, RNode{7744, 7744, t44_2083(), t44_2084()}, RNode{7764, 7764, t44_2085(), t44_2086()}}}}

def t44_2088() -> RT:
  RNode{7780, 7780, RNode{7778, 7778, RTip{}, RTip{}}, RNode{7782, 7782, RTip{}, RNode{7784, 7784, RTip{}, RTip{}}}}

def t44_2089() -> RT:
  RNode{7790, 7790, RNode{7788, 7788, RTip{}, RTip{}}, RNode{7792, 7792, RTip{}, RNode{7794, 7794, RTip{}, RTip{}}}}

def t44_2090() -> RT:
  RNode{7800, 7800, RNode{7798, 7798, RTip{}, RTip{}}, RNode{7802, 7802, RTip{}, RNode{7804, 7804, RTip{}, RTip{}}}}

def t44_2091() -> RT:
  RNode{7810, 7810, RNode{7808, 7808, RTip{}, RTip{}}, RNode{7812, 7812, RTip{}, RNode{7814, 7814, RTip{}, RTip{}}}}

def t44_2092() -> RT:
  RNode{7820, 7820, RNode{7818, 7818, RTip{}, RTip{}}, RNode{7822, 7822, RTip{}, RNode{7824, 7824, RTip{}, RTip{}}}}

def t44_2093() -> RT:
  RNode{7838, 7838, RNode{7828, 7828, RTip{}, RTip{}}, RNode{7840, 7840, RTip{}, RNode{7842, 7842, RTip{}, RTip{}}}}

def t44_2094() -> RT:
  RNode{7848, 7848, RNode{7846, 7846, RTip{}, RTip{}}, RNode{7850, 7850, RTip{}, RNode{7852, 7852, RTip{}, RTip{}}}}

def t44_2095() -> RT:
  RNode{7860, 7860, RNode{7856, 7856, RTip{}, RNode{7858, 7858, RTip{}, RTip{}}}, RNode{7862, 7862, RTip{}, RNode{7864, 7864, RTip{}, RTip{}}}}

def t44_2096() -> RT:
  RNode{7870, 7870, RNode{7868, 7868, RTip{}, RTip{}}, RNode{7872, 7872, RTip{}, RNode{7874, 7874, RTip{}, RTip{}}}}

def t44_2097() -> RT:
  RNode{7880, 7880, RNode{7878, 7878, RTip{}, RTip{}}, RNode{7882, 7882, RTip{}, RNode{7884, 7884, RTip{}, RTip{}}}}

def t44_2098() -> RT:
  RNode{7890, 7890, RNode{7888, 7888, RTip{}, RTip{}}, RNode{7892, 7892, RTip{}, RNode{7894, 7894, RTip{}, RTip{}}}}

def t44_2099() -> RT:
  RNode{7900, 7900, RNode{7898, 7898, RTip{}, RTip{}}, RNode{7902, 7902, RTip{}, RNode{7904, 7904, RTip{}, RTip{}}}}

def t44_2100() -> RT:
  RNode{7910, 7910, RNode{7908, 7908, RTip{}, RTip{}}, RNode{7912, 7912, RTip{}, RNode{7914, 7914, RTip{}, RTip{}}}}

def t44_2101() -> RT:
  RNode{7920, 7920, RNode{7918, 7918, RTip{}, RTip{}}, RNode{7922, 7922, RTip{}, RNode{7924, 7924, RTip{}, RTip{}}}}

def t44_2102() -> RT:
  RNode{7930, 7930, RNode{7928, 7928, RTip{}, RTip{}}, RNode{7932, 7932, RTip{}, RNode{7934, 7934, RTip{}, RTip{}}}}

def t44_2103() -> RT:
  RNode{7992, 7999, RNode{7960, 7965, RTip{}, RNode{7976, 7983, RTip{}, RTip{}}}, RNode{8008, 8013, RTip{}, RNode{8025, 8025, RTip{}, RTip{}}}}

def t44_2087() -> RT:
  RNode{7866, 7866, RNode{7816, 7816, RNode{7796, 7796, RNode{7786, 7786, t44_2088(), t44_2089()}, RNode{7806, 7806, t44_2090(), t44_2091()}}, RNode{7844, 7844, RNode{7826, 7826, t44_2092(), t44_2093()}, RNode{7854, 7854, t44_2094(), t44_2095()}}}, RNode{7906, 7906, RNode{7886, 7886, RNode{7876, 7876, t44_2096(), t44_2097()}, RNode{7896, 7896, t44_2098(), t44_2099()}}, RNode{7926, 7926, RNode{7916, 7916, t44_2100(), t44_2101()}, RNode{7944, 7951, t44_2102(), t44_2103()}}}}

def t44_2105() -> RT:
  RNode{8031, 8031, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8040, 8047, RTip{}, RNode{8120, 8123, RTip{}, RTip{}}}}

def t44_2106() -> RT:
  RNode{8168, 8172, RNode{8152, 8155, RTip{}, RTip{}}, RNode{8184, 8187, RTip{}, RNode{8450, 8450, RTip{}, RTip{}}}}

def t44_2107() -> RT:
  RNode{8464, 8466, RNode{8459, 8461, RTip{}, RTip{}}, RNode{8469, 8469, RTip{}, RNode{8473, 8477, RTip{}, RTip{}}}}

def t44_2108() -> RT:
  RNode{8488, 8488, RNode{8486, 8486, RTip{}, RTip{}}, RNode{8490, 8493, RTip{}, RNode{8496, 8499, RTip{}, RTip{}}}}

def t44_2109() -> RT:
  RNode{8544, 8559, RNode{8517, 8517, RTip{}, RTip{}}, RNode{8579, 8579, RTip{}, RNode{9398, 9423, RTip{}, RTip{}}}}

def t44_2110() -> RT:
  RNode{11362, 11364, RNode{11360, 11360, RTip{}, RTip{}}, RNode{11367, 11367, RTip{}, RNode{11369, 11369, RTip{}, RTip{}}}}

def t44_2111() -> RT:
  RNode{11378, 11378, RNode{11373, 11376, RTip{}, RTip{}}, RNode{11381, 11381, RTip{}, RNode{11390, 11392, RTip{}, RTip{}}}}

def t44_2112() -> RT:
  RNode{11400, 11400, RNode{11396, 11396, RTip{}, RNode{11398, 11398, RTip{}, RTip{}}}, RNode{11402, 11402, RTip{}, RNode{11404, 11404, RTip{}, RTip{}}}}

def t44_2113() -> RT:
  RNode{11410, 11410, RNode{11408, 11408, RTip{}, RTip{}}, RNode{11412, 11412, RTip{}, RNode{11414, 11414, RTip{}, RTip{}}}}

def t44_2114() -> RT:
  RNode{11420, 11420, RNode{11418, 11418, RTip{}, RTip{}}, RNode{11422, 11422, RTip{}, RNode{11424, 11424, RTip{}, RTip{}}}}

def t44_2115() -> RT:
  RNode{11430, 11430, RNode{11428, 11428, RTip{}, RTip{}}, RNode{11432, 11432, RTip{}, RNode{11434, 11434, RTip{}, RTip{}}}}

def t44_2116() -> RT:
  RNode{11440, 11440, RNode{11438, 11438, RTip{}, RTip{}}, RNode{11442, 11442, RTip{}, RNode{11444, 11444, RTip{}, RTip{}}}}

def t44_2117() -> RT:
  RNode{11450, 11450, RNode{11448, 11448, RTip{}, RTip{}}, RNode{11452, 11452, RTip{}, RNode{11454, 11454, RTip{}, RTip{}}}}

def t44_2118() -> RT:
  RNode{11460, 11460, RNode{11458, 11458, RTip{}, RTip{}}, RNode{11462, 11462, RTip{}, RNode{11464, 11464, RTip{}, RTip{}}}}

def t44_2119() -> RT:
  RNode{11470, 11470, RNode{11468, 11468, RTip{}, RTip{}}, RNode{11472, 11472, RTip{}, RNode{11474, 11474, RTip{}, RTip{}}}}

def t44_2120() -> RT:
  RNode{11482, 11482, RNode{11478, 11478, RTip{}, RNode{11480, 11480, RTip{}, RTip{}}}, RNode{11484, 11484, RTip{}, RNode{11486, 11486, RTip{}, RTip{}}}}

def t44_2104() -> RT:
  RNode{11406, 11406, RNode{8510, 8511, RNode{8455, 8455, RNode{8136, 8139, t44_2105(), t44_2106()}, RNode{8484, 8484, t44_2107(), t44_2108()}}, RNode{11371, 11371, RNode{11264, 11311, t44_2109(), t44_2110()}, RNode{11394, 11394, t44_2111(), t44_2112()}}}, RNode{11446, 11446, RNode{11426, 11426, RNode{11416, 11416, t44_2113(), t44_2114()}, RNode{11436, 11436, t44_2115(), t44_2116()}}, RNode{11466, 11466, RNode{11456, 11456, t44_2117(), t44_2118()}, RNode{11476, 11476, t44_2119(), t44_2120()}}}}

def t44_2122() -> RT:
  RNode{11499, 11499, RNode{11490, 11490, RTip{}, RTip{}}, RNode{11501, 11501, RTip{}, RNode{11506, 11506, RTip{}, RTip{}}}}

def t44_2123() -> RT:
  RNode{42564, 42564, RNode{42562, 42562, RTip{}, RTip{}}, RNode{42566, 42566, RTip{}, RNode{42568, 42568, RTip{}, RTip{}}}}

def t44_2124() -> RT:
  RNode{42574, 42574, RNode{42572, 42572, RTip{}, RTip{}}, RNode{42576, 42576, RTip{}, RNode{42578, 42578, RTip{}, RTip{}}}}

def t44_2125() -> RT:
  RNode{42584, 42584, RNode{42582, 42582, RTip{}, RTip{}}, RNode{42586, 42586, RTip{}, RNode{42588, 42588, RTip{}, RTip{}}}}

def t44_2126() -> RT:
  RNode{42594, 42594, RNode{42592, 42592, RTip{}, RTip{}}, RNode{42596, 42596, RTip{}, RNode{42598, 42598, RTip{}, RTip{}}}}

def t44_2127() -> RT:
  RNode{42604, 42604, RNode{42602, 42602, RTip{}, RTip{}}, RNode{42624, 42624, RTip{}, RNode{42626, 42626, RTip{}, RTip{}}}}

def t44_2128() -> RT:
  RNode{42632, 42632, RNode{42630, 42630, RTip{}, RTip{}}, RNode{42634, 42634, RTip{}, RNode{42636, 42636, RTip{}, RTip{}}}}

def t44_2129() -> RT:
  RNode{42644, 42644, RNode{42640, 42640, RTip{}, RNode{42642, 42642, RTip{}, RTip{}}}, RNode{42646, 42646, RTip{}, RNode{42648, 42648, RTip{}, RTip{}}}}

def t44_2130() -> RT:
  RNode{42788, 42788, RNode{42786, 42786, RTip{}, RTip{}}, RNode{42790, 42790, RTip{}, RNode{42792, 42792, RTip{}, RTip{}}}}

def t44_2131() -> RT:
  RNode{42798, 42798, RNode{42796, 42796, RTip{}, RTip{}}, RNode{42802, 42802, RTip{}, RNode{42804, 42804, RTip{}, RTip{}}}}

def t44_2132() -> RT:
  RNode{42810, 42810, RNode{42808, 42808, RTip{}, RTip{}}, RNode{42812, 42812, RTip{}, RNode{42814, 42814, RTip{}, RTip{}}}}

def t44_2133() -> RT:
  RNode{42820, 42820, RNode{42818, 42818, RTip{}, RTip{}}, RNode{42822, 42822, RTip{}, RNode{42824, 42824, RTip{}, RTip{}}}}

def t44_2134() -> RT:
  RNode{42830, 42830, RNode{42828, 42828, RTip{}, RTip{}}, RNode{42832, 42832, RTip{}, RNode{42834, 42834, RTip{}, RTip{}}}}

def t44_2135() -> RT:
  RNode{42840, 42840, RNode{42838, 42838, RTip{}, RTip{}}, RNode{42842, 42842, RTip{}, RNode{42844, 42844, RTip{}, RTip{}}}}

def t44_2136() -> RT:
  RNode{42850, 42850, RNode{42848, 42848, RTip{}, RTip{}}, RNode{42852, 42852, RTip{}, RNode{42854, 42854, RTip{}, RTip{}}}}

def t44_2137() -> RT:
  RNode{42862, 42862, RNode{42858, 42858, RTip{}, RNode{42860, 42860, RTip{}, RTip{}}}, RNode{42873, 42873, RTip{}, RNode{42875, 42875, RTip{}, RTip{}}}}

def t44_2121() -> RT:
  RNode{42650, 42650, RNode{42590, 42590, RNode{42570, 42570, RNode{42560, 42560, t44_2122(), t44_2123()}, RNode{42580, 42580, t44_2124(), t44_2125()}}, RNode{42628, 42628, RNode{42600, 42600, t44_2126(), t44_2127()}, RNode{42638, 42638, t44_2128(), t44_2129()}}}, RNode{42826, 42826, RNode{42806, 42806, RNode{42794, 42794, t44_2130(), t44_2131()}, RNode{42816, 42816, t44_2132(), t44_2133()}}, RNode{42846, 42846, RNode{42836, 42836, t44_2134(), t44_2135()}, RNode{42856, 42856, t44_2136(), t44_2137()}}}}

def t44_2139() -> RT:
  RNode{42882, 42882, RNode{42880, 42880, RTip{}, RTip{}}, RNode{42884, 42884, RTip{}, RNode{42886, 42886, RTip{}, RTip{}}}}

def t44_2140() -> RT:
  RNode{42896, 42896, RNode{42893, 42893, RTip{}, RTip{}}, RNode{42898, 42898, RTip{}, RNode{42902, 42902, RTip{}, RTip{}}}}

def t44_2141() -> RT:
  RNode{42908, 42908, RNode{42906, 42906, RTip{}, RTip{}}, RNode{42910, 42910, RTip{}, RNode{42912, 42912, RTip{}, RTip{}}}}

def t44_2142() -> RT:
  RNode{42918, 42918, RNode{42916, 42916, RTip{}, RTip{}}, RNode{42920, 42920, RTip{}, RNode{42922, 42926, RTip{}, RTip{}}}}

def t44_2143() -> RT:
  RNode{42936, 42936, RNode{42934, 42934, RTip{}, RTip{}}, RNode{42938, 42938, RTip{}, RNode{42940, 42940, RTip{}, RTip{}}}}

def t44_2144() -> RT:
  RNode{42946, 42946, RNode{42944, 42944, RTip{}, RTip{}}, RNode{42948, 42951, RTip{}, RNode{42953, 42953, RTip{}, RTip{}}}}

def t44_2145() -> RT:
  RNode{42966, 42966, RNode{42960, 42960, RTip{}, RTip{}}, RNode{42968, 42968, RTip{}, RNode{42970, 42970, RTip{}, RTip{}}}}

def t44_2146() -> RT:
  RNode{66560, 66599, RNode{42997, 42997, RTip{}, RNode{65313, 65338, RTip{}, RTip{}}}, RNode{66736, 66771, RTip{}, RNode{66928, 66938, RTip{}, RTip{}}}}

def t44_2147() -> RT:
  RNode{66964, 66965, RNode{66956, 66962, RTip{}, RTip{}}, RNode{68736, 68786, RTip{}, RNode{68944, 68965, RTip{}, RTip{}}}}

def t44_2148() -> RT:
  RNode{119808, 119833, RNode{93760, 93791, RTip{}, RTip{}}, RNode{119860, 119885, RTip{}, RNode{119912, 119937, RTip{}, RTip{}}}}

def t44_2149() -> RT:
  RNode{119970, 119970, RNode{119966, 119967, RTip{}, RTip{}}, RNode{119973, 119974, RTip{}, RNode{119977, 119980, RTip{}, RTip{}}}}

def t44_2150() -> RT:
  RNode{120071, 120074, RNode{120016, 120041, RTip{}, RNode{120068, 120069, RTip{}, RTip{}}}, RNode{120077, 120084, RTip{}, RNode{120086, 120092, RTip{}, RTip{}}}}

def t44_2151() -> RT:
  RNode{120128, 120132, RNode{120123, 120126, RTip{}, RTip{}}, RNode{120134, 120134, RTip{}, RNode{120138, 120144, RTip{}, RTip{}}}}

def t44_2152() -> RT:
  RNode{120276, 120301, RNode{120224, 120249, RTip{}, RTip{}}, RNode{120328, 120353, RTip{}, RNode{120380, 120405, RTip{}, RTip{}}}}

def t44_2153() -> RT:
  RNode{120546, 120570, RNode{120488, 120512, RTip{}, RTip{}}, RNode{120604, 120628, RTip{}, RNode{120662, 120686, RTip{}, RTip{}}}}

def t44_2154() -> RT:
  RNode{127280, 127305, RNode{120778, 120778, RTip{}, RNode{125184, 125217, RTip{}, RTip{}}}, RNode{127312, 127337, RTip{}, RNode{127344, 127369, RTip{}, RTip{}}}}

def t44_2138() -> RT:
  RNode{66940, 66954, RNode{42928, 42932, RNode{42904, 42904, RNode{42891, 42891, t44_2139(), t44_2140()}, RNode{42914, 42914, t44_2141(), t44_2142()}}, RNode{42955, 42956, RNode{42942, 42942, t44_2143(), t44_2144()}, RNode{42972, 42972, t44_2145(), t44_2146()}}}, RNode{120120, 120121, RNode{119964, 119964, RNode{71840, 71871, t44_2147(), t44_2148()}, RNode{119982, 119989, t44_2149(), t44_2150()}}, RNode{120432, 120457, RNode{120172, 120197, t44_2151(), t44_2152()}, RNode{120720, 120744, t44_2153(), t44_2154()}}}}

def t44() -> RT:
  RNode{7776, 7776, RNode{998, 998, RNode{437, 437, t44_2019(), t44_2036()}, RNode{1276, 1276, t44_2053(), t44_2070()}}, RNode{11488, 11488, RNode{8027, 8027, t44_2087(), t44_2104()}, RNode{42877, 42878, t44_2121(), t44_2138()}}}

def t44io_2156() -> RT:
  RNode{192, 214, RTip{}, RTip{}}

def t44io_2157() -> RT:
  RNode{306, 311, RTip{}, RTip{}}

def t44io_2158() -> RT:
  RNode{398, 425, RTip{}, RTip{}}

def t44io_2159() -> RT:
  RNode{497, 544, RTip{}, RTip{}}

def t44io_2160() -> RT:
  RNode{598, 599, RTip{}, RTip{}}

def t44io_2161() -> RT:
  RNode{608, 609, RTip{}, RTip{}}

def t44io_2155() -> RT:
  RNode{428, 441, RNode{216, 246, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{181, 181, RTip{}, t44io_2156()}}, RNode{313, 328, RNode{248, 304, RTip{}, t44io_2157()}, RNode{330, 396, RTip{}, t44io_2158()}}}, RNode{546, 563, RNode{447, 447, RNode{444, 445, RTip{}, RTip{}}, RNode{452, 495, RTip{}, t44io_2159()}}, RNode{601, 601, RNode{570, 596, RTip{}, t44io_2160()}, RNode{603, 604, RTip{}, t44io_2161()}}}}

def t44io_2163() -> RT:
  RNode{629, 629, RTip{}, RTip{}}

def t44io_2164() -> RT:
  RNode{642, 643, RTip{}, RTip{}}

def t44io_2165() -> RT:
  RNode{669, 670, RTip{}, RTip{}}

def t44io_2166() -> RT:
  RNode{886, 887, RTip{}, RTip{}}

def t44io_2167() -> RT:
  RNode{902, 902, RTip{}, RTip{}}

def t44io_2168() -> RT:
  RNode{910, 911, RTip{}, RTip{}}

def t44io_2169() -> RT:
  RNode{945, 1013, RTip{}, RTip{}}

def t44io_2162() -> RT:
  RNode{837, 837, RNode{637, 637, RNode{623, 623, RNode{616, 620, RTip{}, RTip{}}, RNode{625, 626, RTip{}, t44io_2163()}}, RNode{647, 652, RNode{640, 640, RTip{}, t44io_2164()}, RNode{658, 658, RTip{}, t44io_2165()}}}, RNode{904, 906, RNode{891, 893, RNode{880, 883, RTip{}, t44io_2166()}, RNode{895, 895, RTip{}, t44io_2167()}}, RNode{913, 929, RNode{908, 908, RTip{}, t44io_2168()}, RNode{931, 943, RTip{}, t44io_2169()}}}}

def t44io_2171() -> RT:
  RNode{1377, 1414, RTip{}, RTip{}}

def t44io_2172() -> RT:
  RNode{4301, 4301, RTip{}, RTip{}}

def t44io_2173() -> RT:
  RNode{5024, 5109, RTip{}, RTip{}}

def t44io_2174() -> RT:
  RNode{7312, 7354, RTip{}, RTip{}}

def t44io_2175() -> RT:
  RNode{7549, 7549, RTip{}, RTip{}}

def t44io_2176() -> RT:
  RNode{7835, 7835, RTip{}, RTip{}}

def t44io_2177() -> RT:
  RNode{7960, 7965, RTip{}, RTip{}}

def t44io_2170() -> RT:
  RNode{5112, 5117, RNode{4256, 4293, RNode{1162, 1327, RNode{1021, 1153, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, t44io_2171()}}, RNode{4304, 4346, RNode{4295, 4295, RTip{}, t44io_2172()}, RNode{4349, 4351, RTip{}, t44io_2173()}}}, RNode{7566, 7566, RNode{7357, 7359, RNode{7296, 7306, RTip{}, t44io_2174()}, RNode{7545, 7545, RTip{}, t44io_2175()}}, RNode{7838, 7838, RNode{7680, 7829, RTip{}, t44io_2176()}, RNode{7840, 7957, RTip{}, t44io_2177()}}}}

def t44io_2179() -> RT:
  RNode{8021, 8021, RTip{}, RTip{}}

def t44io_2180() -> RT:
  RNode{8027, 8027, RTip{}, RTip{}}

def t44io_2181() -> RT:
  RNode{8112, 8113, RTip{}, RTip{}}

def t44io_2182() -> RT:
  RNode{8136, 8139, RTip{}, RTip{}}

def t44io_2183() -> RT:
  RNode{8160, 8161, RTip{}, RTip{}}

def t44io_2184() -> RT:
  RNode{8184, 8187, RTip{}, RTip{}}

def t44io_2185() -> RT:
  RNode{8459, 8461, RTip{}, RTip{}}

def t44io_2178() -> RT:
  RNode{8120, 8123, RNode{8023, 8023, RNode{8017, 8017, RNode{8008, 8013, RTip{}, RTip{}}, RNode{8019, 8019, RTip{}, t44io_2179()}}, RNode{8029, 8029, RNode{8025, 8025, RTip{}, t44io_2180()}, RNode{8031, 8061, RTip{}, t44io_2181()}}}, RNode{8165, 8165, RNode{8144, 8145, RNode{8126, 8126, RTip{}, t44io_2182()}, RNode{8152, 8155, RTip{}, t44io_2183()}}, RNode{8450, 8450, RNode{8168, 8172, RTip{}, t44io_2184()}, RNode{8455, 8455, RTip{}, t44io_2185()}}}}

def t44io_2187() -> RT:
  RNode{8486, 8486, RTip{}, RTip{}}

def t44io_2188() -> RT:
  RNode{8496, 8499, RTip{}, RTip{}}

def t44io_2189() -> RT:
  RNode{8526, 8526, RTip{}, RTip{}}

def t44io_2190() -> RT:
  RNode{11378, 11379, RTip{}, RTip{}}

def t44io_2191() -> RT:
  RNode{11499, 11502, RTip{}, RTip{}}

def t44io_2192() -> RT:
  RNode{11559, 11559, RTip{}, RTip{}}

def t44io_2186() -> RT:
  RNode{8544, 8575, RNode{8488, 8488, RNode{8473, 8477, RNode{8469, 8469, RTip{}, RTip{}}, RNode{8484, 8484, RTip{}, t44io_2187()}}, RNode{8510, 8511, RNode{8490, 8493, RTip{}, t44io_2188()}, RNode{8517, 8517, RTip{}, t44io_2189()}}}, RNode{11381, 11382, RNode{9398, 9449, RNode{8579, 8580, RTip{}, RTip{}}, RNode{11264, 11376, RTip{}, t44io_2190()}}, RNode{11506, 11507, RNode{11390, 11491, RTip{}, t44io_2191()}, RNode{11520, 11557, RTip{}, t44io_2192()}}}}

def t44io_2194() -> RT:
  RNode{42802, 42863, RTip{}, RTip{}}

def t44io_2195() -> RT:
  RNode{42896, 42900, RTip{}, RTip{}}

def t44io_2196() -> RT:
  RNode{42960, 42961, RTip{}, RTip{}}

def t44io_2197() -> RT:
  RNode{43859, 43859, RTip{}, RTip{}}

def t44io_2198() -> RT:
  RNode{65345, 65370, RTip{}, RTip{}}

def t44io_2199() -> RT:
  RNode{66776, 66811, RTip{}, RTip{}}

def t44io_2200() -> RT:
  RNode{66956, 66962, RTip{}, RTip{}}

def t44io_2193() -> RT:
  RNode{42966, 42972, RNode{42873, 42887, RNode{42624, 42651, RNode{42560, 42605, RTip{}, RTip{}}, RNode{42786, 42799, RTip{}, t44io_2194()}}, RNode{42902, 42926, RNode{42891, 42893, RTip{}, t44io_2195()}, RNode{42928, 42957, RTip{}, t44io_2196()}}}, RNode{66560, 66639, RNode{43888, 43967, RNode{42997, 42998, RTip{}, t44io_2197()}, RNode{65313, 65338, RTip{}, t44io_2198()}}, RNode{66928, 66938, RNode{66736, 66771, RTip{}, t44io_2199()}, RNode{66940, 66954, RTip{}, t44io_2200()}}}}

def t44io_2202() -> RT:
  RNode{67003, 67004, RTip{}, RTip{}}

def t44io_2203() -> RT:
  RNode{68944, 68965, RTip{}, RTip{}}

def t44io_2204() -> RT:
  RNode{93760, 93823, RTip{}, RTip{}}

def t44io_2205() -> RT:
  RNode{119912, 119937, RTip{}, RTip{}}

def t44io_2206() -> RT:
  RNode{119970, 119970, RTip{}, RTip{}}

def t44io_2207() -> RT:
  RNode{119982, 119989, RTip{}, RTip{}}

def t44io_2208() -> RT:
  RNode{120071, 120074, RTip{}, RTip{}}

def t44io_2201() -> RT:
  RNode{119808, 119833, RNode{68736, 68786, RNode{66979, 66993, RNode{66967, 66977, RTip{}, RTip{}}, RNode{66995, 67001, RTip{}, t44io_2202()}}, RNode{68976, 68997, RNode{68800, 68850, RTip{}, t44io_2203()}, RNode{71840, 71903, RTip{}, t44io_2204()}}}, RNode{119973, 119974, RNode{119964, 119964, RNode{119860, 119885, RTip{}, t44io_2205()}, RNode{119966, 119967, RTip{}, t44io_2206()}}, RNode{120016, 120041, RNode{119977, 119980, RTip{}, t44io_2207()}, RNode{120068, 120069, RTip{}, t44io_2208()}}}}

def t44io_2210() -> RT:
  RNode{120128, 120132, RTip{}, RTip{}}

def t44io_2211() -> RT:
  RNode{120172, 120197, RTip{}, RTip{}}

def t44io_2212() -> RT:
  RNode{120328, 120353, RTip{}, RTip{}}

def t44io_2213() -> RT:
  RNode{120488, 120512, RTip{}, RTip{}}

def t44io_2214() -> RT:
  RNode{120662, 120686, RTip{}, RTip{}}

def t44io_2215() -> RT:
  RNode{125184, 125251, RTip{}, RTip{}}

def t44io_2216() -> RT:
  RNode{127344, 127369, RTip{}, RTip{}}

def t44io_2209() -> RT:
  RNode{120380, 120405, RNode{120134, 120134, RNode{120120, 120121, RNode{120086, 120092, RTip{}, RTip{}}, RNode{120123, 120126, RTip{}, t44io_2210()}}, RNode{120224, 120249, RNode{120138, 120144, RTip{}, t44io_2211()}, RNode{120276, 120301, RTip{}, t44io_2212()}}}, RNode{120720, 120744, RNode{120546, 120570, RNode{120432, 120457, RTip{}, t44io_2213()}, RNode{120604, 120628, RTip{}, t44io_2214()}}, RNode{127280, 127305, RNode{120778, 120778, RTip{}, t44io_2215()}, RNode{127312, 127337, RTip{}, t44io_2216()}}}}

def t44io() -> RT:
  RNode{8464, 8466, RNode{1015, 1019, RNode{611, 614, t44io_2155(), t44io_2162()}, RNode{7968, 8005, t44io_2170(), t44io_2178()}}, RNode{66964, 66965, RNode{11565, 11565, t44io_2186(), t44io_2193()}, RNode{120077, 120084, t44io_2201(), t44io_2209()}}}

def t44no_2217() -> RT:
  RNode{981, 8449, RNode{0, 303, RTip{}, RNode{305, 977, RTip{}, RTip{}}}, RNode{8451, 8454, RTip{}, RNode{8456, 8458, RTip{}, RTip{}}}}

def t44no_2218() -> RT:
  RNode{8478, 8483, RNode{8467, 8468, RTip{}, RNode{8470, 8472, RTip{}, RTip{}}}, RNode{8485, 8487, RTip{}, RNode{8489, 8491, RTip{}, RTip{}}}}

def t44no_2219() -> RT:
  RNode{8512, 8516, RNode{8498, 8498, RTip{}, RNode{8500, 8509, RTip{}, RTip{}}}, RNode{8518, 119807, RTip{}, RNode{119834, 119859, RTip{}, RTip{}}}}

def t44no_2220() -> RT:
  RNode{119968, 119969, RNode{119938, 119963, RTip{}, RNode{119965, 119965, RTip{}, RTip{}}}, RNode{119975, 119976, RNode{119971, 119972, RTip{}, RTip{}}, RNode{119981, 119981, RTip{}, RTip{}}}}

def t44no_2221() -> RT:
  RNode{120075, 120076, RNode{120042, 120067, RTip{}, RNode{120070, 120070, RTip{}, RTip{}}}, RNode{120085, 120085, RTip{}, RNode{120093, 120119, RTip{}, RTip{}}}}

def t44no_2222() -> RT:
  RNode{120135, 120137, RNode{120127, 120127, RTip{}, RNode{120133, 120133, RTip{}, RTip{}}}, RNode{120198, 120223, RNode{120145, 120171, RTip{}, RTip{}}, RNode{120250, 120275, RTip{}, RTip{}}}}

def t44no_2223() -> RT:
  RNode{120458, 120487, RNode{120354, 120379, RTip{}, RNode{120406, 120431, RTip{}, RTip{}}}, RNode{120513, 120545, RTip{}, RNode{120571, 120603, RTip{}, RTip{}}}}

def t44no_2224() -> RT:
  RNode{120779, 127279, RNode{120687, 120719, RTip{}, RNode{120745, 120777, RTip{}, RTip{}}}, RNode{127338, 127343, RNode{127306, 127311, RTip{}, RTip{}}, RNode{127370, 1114111, RTip{}, RTip{}}}}

def t44no() -> RT:
  RNode{119990, 120015, RNode{8494, 8495, RNode{8462, 8463, t44no_2217(), t44no_2218()}, RNode{119886, 119911, t44no_2219(), t44no_2220()}}, RNode{120302, 120327, RNode{120122, 120122, t44no_2221(), t44no_2222()}, RNode{120629, 120661, t44no_2223(), t44no_2224()}}}

def up_44(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t44(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t44io(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t44no(), False{}, RTip{}, RTip{}}

# \p{Lowercase}: 675 ranges
def t45_2226() -> RT:
  RNode{170, 170, RNode{97, 122, RTip{}, RTip{}}, RNode{181, 181, RTip{}, RNode{186, 186, RTip{}, RTip{}}}}

def t45_2227() -> RT:
  RNode{257, 257, RNode{248, 255, RTip{}, RTip{}}, RNode{259, 259, RTip{}, RNode{261, 261, RTip{}, RTip{}}}}

def t45_2228() -> RT:
  RNode{267, 267, RNode{265, 265, RTip{}, RTip{}}, RNode{269, 269, RTip{}, RNode{271, 271, RTip{}, RTip{}}}}

def t45_2229() -> RT:
  RNode{279, 279, RNode{275, 275, RTip{}, RNode{277, 277, RTip{}, RTip{}}}, RNode{281, 281, RTip{}, RNode{283, 283, RTip{}, RTip{}}}}

def t45_2230() -> RT:
  RNode{289, 289, RNode{287, 287, RTip{}, RTip{}}, RNode{291, 291, RTip{}, RNode{293, 293, RTip{}, RTip{}}}}

def t45_2231() -> RT:
  RNode{299, 299, RNode{297, 297, RTip{}, RTip{}}, RNode{301, 301, RTip{}, RNode{303, 303, RTip{}, RTip{}}}}

def t45_2232() -> RT:
  RNode{309, 309, RNode{307, 307, RTip{}, RTip{}}, RNode{311, 312, RTip{}, RNode{314, 314, RTip{}, RTip{}}}}

def t45_2233() -> RT:
  RNode{322, 322, RNode{318, 318, RTip{}, RNode{320, 320, RTip{}, RTip{}}}, RNode{324, 324, RTip{}, RNode{326, 326, RTip{}, RTip{}}}}

def t45_2234() -> RT:
  RNode{333, 333, RNode{331, 331, RTip{}, RTip{}}, RNode{335, 335, RTip{}, RNode{337, 337, RTip{}, RTip{}}}}

def t45_2235() -> RT:
  RNode{343, 343, RNode{341, 341, RTip{}, RTip{}}, RNode{345, 345, RTip{}, RNode{347, 347, RTip{}, RTip{}}}}

def t45_2236() -> RT:
  RNode{353, 353, RNode{351, 351, RTip{}, RTip{}}, RNode{355, 355, RTip{}, RNode{357, 357, RTip{}, RTip{}}}}

def t45_2237() -> RT:
  RNode{365, 365, RNode{361, 361, RTip{}, RNode{363, 363, RTip{}, RTip{}}}, RNode{367, 367, RTip{}, RNode{369, 369, RTip{}, RTip{}}}}

def t45_2238() -> RT:
  RNode{375, 375, RNode{373, 373, RTip{}, RTip{}}, RNode{378, 378, RTip{}, RNode{380, 380, RTip{}, RTip{}}}}

def t45_2239() -> RT:
  RNode{389, 389, RNode{387, 387, RTip{}, RTip{}}, RNode{392, 392, RTip{}, RNode{396, 397, RTip{}, RTip{}}}}

def t45_2240() -> RT:
  RNode{409, 411, RNode{405, 405, RTip{}, RTip{}}, RNode{414, 414, RTip{}, RNode{417, 417, RTip{}, RTip{}}}}

def t45_2241() -> RT:
  RNode{426, 427, RNode{421, 421, RTip{}, RNode{424, 424, RTip{}, RTip{}}}, RNode{429, 429, RTip{}, RNode{432, 432, RTip{}, RTip{}}}}

def t45_2225() -> RT:
  RNode{328, 329, RNode{285, 285, RNode{263, 263, RNode{223, 246, t45_2226(), t45_2227()}, RNode{273, 273, t45_2228(), t45_2229()}}, RNode{305, 305, RNode{295, 295, t45_2230(), t45_2231()}, RNode{316, 316, t45_2232(), t45_2233()}}}, RNode{371, 371, RNode{349, 349, RNode{339, 339, t45_2234(), t45_2235()}, RNode{359, 359, t45_2236(), t45_2237()}}, RNode{402, 402, RNode{382, 384, t45_2238(), t45_2239()}, RNode{419, 419, t45_2240(), t45_2241()}}}}

def t45_2243() -> RT:
  RNode{441, 442, RNode{438, 438, RTip{}, RTip{}}, RNode{445, 447, RTip{}, RNode{454, 454, RTip{}, RTip{}}}}

def t45_2244() -> RT:
  RNode{462, 462, RNode{460, 460, RTip{}, RTip{}}, RNode{464, 464, RTip{}, RNode{466, 466, RTip{}, RTip{}}}}

def t45_2245() -> RT:
  RNode{472, 472, RNode{470, 470, RTip{}, RTip{}}, RNode{474, 474, RTip{}, RNode{476, 477, RTip{}, RTip{}}}}

def t45_2246() -> RT:
  RNode{485, 485, RNode{481, 481, RTip{}, RNode{483, 483, RTip{}, RTip{}}}, RNode{487, 487, RTip{}, RNode{489, 489, RTip{}, RTip{}}}}

def t45_2247() -> RT:
  RNode{495, 496, RNode{493, 493, RTip{}, RTip{}}, RNode{499, 499, RTip{}, RNode{501, 501, RTip{}, RTip{}}}}

def t45_2248() -> RT:
  RNode{509, 509, RNode{507, 507, RTip{}, RTip{}}, RNode{511, 511, RTip{}, RNode{513, 513, RTip{}, RTip{}}}}

def t45_2249() -> RT:
  RNode{519, 519, RNode{517, 517, RTip{}, RTip{}}, RNode{521, 521, RTip{}, RNode{523, 523, RTip{}, RTip{}}}}

def t45_2250() -> RT:
  RNode{531, 531, RNode{527, 527, RTip{}, RNode{529, 529, RTip{}, RTip{}}}, RNode{533, 533, RTip{}, RNode{535, 535, RTip{}, RTip{}}}}

def t45_2251() -> RT:
  RNode{541, 541, RNode{539, 539, RTip{}, RTip{}}, RNode{543, 543, RTip{}, RNode{545, 545, RTip{}, RTip{}}}}

def t45_2252() -> RT:
  RNode{551, 551, RNode{549, 549, RTip{}, RTip{}}, RNode{553, 553, RTip{}, RNode{555, 555, RTip{}, RTip{}}}}

def t45_2253() -> RT:
  RNode{561, 561, RNode{559, 559, RTip{}, RTip{}}, RNode{563, 569, RTip{}, RNode{572, 572, RTip{}, RTip{}}}}

def t45_2254() -> RT:
  RNode{585, 585, RNode{578, 578, RTip{}, RNode{583, 583, RTip{}, RTip{}}}, RNode{587, 587, RTip{}, RNode{589, 589, RTip{}, RTip{}}}}

def t45_2255() -> RT:
  RNode{704, 705, RNode{661, 696, RTip{}, RTip{}}, RNode{736, 740, RTip{}, RNode{837, 837, RTip{}, RTip{}}}}

def t45_2256() -> RT:
  RNode{890, 893, RNode{883, 883, RTip{}, RNode{887, 887, RTip{}, RTip{}}}, RNode{912, 912, RTip{}, RNode{940, 974, RTip{}, RTip{}}}}

def t45_2257() -> RT:
  RNode{985, 985, RNode{981, 983, RTip{}, RTip{}}, RNode{987, 987, RTip{}, RNode{989, 989, RTip{}, RTip{}}}}

def t45_2258() -> RT:
  RNode{997, 997, RNode{993, 993, RTip{}, RNode{995, 995, RTip{}, RTip{}}}, RNode{999, 999, RTip{}, RNode{1001, 1001, RTip{}, RTip{}}}}

def t45_2242() -> RT:
  RNode{537, 537, RNode{491, 491, RNode{468, 468, RNode{457, 457, t45_2243(), t45_2244()}, RNode{479, 479, t45_2245(), t45_2246()}}, RNode{515, 515, RNode{505, 505, t45_2247(), t45_2248()}, RNode{525, 525, t45_2249(), t45_2250()}}}, RNode{591, 659, RNode{557, 557, RNode{547, 547, t45_2251(), t45_2252()}, RNode{575, 576, t45_2253(), t45_2254()}}, RNode{976, 977, RNode{881, 881, t45_2255(), t45_2256()}, RNode{991, 991, t45_2257(), t45_2258()}}}}

def t45_2260() -> RT:
  RNode{1007, 1011, RNode{1005, 1005, RTip{}, RTip{}}, RNode{1013, 1013, RTip{}, RNode{1016, 1016, RTip{}, RTip{}}}}

def t45_2261() -> RT:
  RNode{1121, 1121, RNode{1072, 1119, RTip{}, RTip{}}, RNode{1123, 1123, RTip{}, RNode{1125, 1125, RTip{}, RTip{}}}}

def t45_2262() -> RT:
  RNode{1131, 1131, RNode{1129, 1129, RTip{}, RTip{}}, RNode{1133, 1133, RTip{}, RNode{1135, 1135, RTip{}, RTip{}}}}

def t45_2263() -> RT:
  RNode{1143, 1143, RNode{1139, 1139, RTip{}, RNode{1141, 1141, RTip{}, RTip{}}}, RNode{1145, 1145, RTip{}, RNode{1147, 1147, RTip{}, RTip{}}}}

def t45_2264() -> RT:
  RNode{1153, 1153, RNode{1151, 1151, RTip{}, RTip{}}, RNode{1163, 1163, RTip{}, RNode{1165, 1165, RTip{}, RTip{}}}}

def t45_2265() -> RT:
  RNode{1171, 1171, RNode{1169, 1169, RTip{}, RTip{}}, RNode{1173, 1173, RTip{}, RNode{1175, 1175, RTip{}, RTip{}}}}

def t45_2266() -> RT:
  RNode{1181, 1181, RNode{1179, 1179, RTip{}, RTip{}}, RNode{1183, 1183, RTip{}, RNode{1185, 1185, RTip{}, RTip{}}}}

def t45_2267() -> RT:
  RNode{1193, 1193, RNode{1189, 1189, RTip{}, RNode{1191, 1191, RTip{}, RTip{}}}, RNode{1195, 1195, RTip{}, RNode{1197, 1197, RTip{}, RTip{}}}}

def t45_2268() -> RT:
  RNode{1203, 1203, RNode{1201, 1201, RTip{}, RTip{}}, RNode{1205, 1205, RTip{}, RNode{1207, 1207, RTip{}, RTip{}}}}

def t45_2269() -> RT:
  RNode{1213, 1213, RNode{1211, 1211, RTip{}, RTip{}}, RNode{1215, 1215, RTip{}, RNode{1218, 1218, RTip{}, RTip{}}}}

def t45_2270() -> RT:
  RNode{1224, 1224, RNode{1222, 1222, RTip{}, RTip{}}, RNode{1226, 1226, RTip{}, RNode{1228, 1228, RTip{}, RTip{}}}}

def t45_2271() -> RT:
  RNode{1237, 1237, RNode{1233, 1233, RTip{}, RNode{1235, 1235, RTip{}, RTip{}}}, RNode{1239, 1239, RTip{}, RNode{1241, 1241, RTip{}, RTip{}}}}

def t45_2272() -> RT:
  RNode{1247, 1247, RNode{1245, 1245, RTip{}, RTip{}}, RNode{1249, 1249, RTip{}, RNode{1251, 1251, RTip{}, RTip{}}}}

def t45_2273() -> RT:
  RNode{1257, 1257, RNode{1255, 1255, RTip{}, RTip{}}, RNode{1259, 1259, RTip{}, RNode{1261, 1261, RTip{}, RTip{}}}}

def t45_2274() -> RT:
  RNode{1267, 1267, RNode{1265, 1265, RTip{}, RTip{}}, RNode{1269, 1269, RTip{}, RNode{1271, 1271, RTip{}, RTip{}}}}

def t45_2275() -> RT:
  RNode{1279, 1279, RNode{1275, 1275, RTip{}, RNode{1277, 1277, RTip{}, RTip{}}}, RNode{1281, 1281, RTip{}, RNode{1283, 1283, RTip{}, RTip{}}}}

def t45_2259() -> RT:
  RNode{1199, 1199, RNode{1149, 1149, RNode{1127, 1127, RNode{1019, 1020, t45_2260(), t45_2261()}, RNode{1137, 1137, t45_2262(), t45_2263()}}, RNode{1177, 1177, RNode{1167, 1167, t45_2264(), t45_2265()}, RNode{1187, 1187, t45_2266(), t45_2267()}}}, RNode{1243, 1243, RNode{1220, 1220, RNode{1209, 1209, t45_2268(), t45_2269()}, RNode{1230, 1231, t45_2270(), t45_2271()}}, RNode{1263, 1263, RNode{1253, 1253, t45_2272(), t45_2273()}, RNode{1273, 1273, t45_2274(), t45_2275()}}}}

def t45_2277() -> RT:
  RNode{1289, 1289, RNode{1287, 1287, RTip{}, RTip{}}, RNode{1291, 1291, RTip{}, RNode{1293, 1293, RTip{}, RTip{}}}}

def t45_2278() -> RT:
  RNode{1299, 1299, RNode{1297, 1297, RTip{}, RTip{}}, RNode{1301, 1301, RTip{}, RNode{1303, 1303, RTip{}, RTip{}}}}

def t45_2279() -> RT:
  RNode{1309, 1309, RNode{1307, 1307, RTip{}, RTip{}}, RNode{1311, 1311, RTip{}, RNode{1313, 1313, RTip{}, RTip{}}}}

def t45_2280() -> RT:
  RNode{1321, 1321, RNode{1317, 1317, RTip{}, RNode{1319, 1319, RTip{}, RTip{}}}, RNode{1323, 1323, RTip{}, RNode{1325, 1325, RTip{}, RTip{}}}}

def t45_2281() -> RT:
  RNode{4304, 4346, RNode{1376, 1416, RTip{}, RTip{}}, RNode{4348, 4351, RTip{}, RNode{5112, 5117, RTip{}, RTip{}}}}

def t45_2282() -> RT:
  RNode{7424, 7615, RNode{7306, 7306, RTip{}, RTip{}}, RNode{7681, 7681, RTip{}, RNode{7683, 7683, RTip{}, RTip{}}}}

def t45_2283() -> RT:
  RNode{7689, 7689, RNode{7687, 7687, RTip{}, RTip{}}, RNode{7691, 7691, RTip{}, RNode{7693, 7693, RTip{}, RTip{}}}}

def t45_2284() -> RT:
  RNode{7701, 7701, RNode{7697, 7697, RTip{}, RNode{7699, 7699, RTip{}, RTip{}}}, RNode{7703, 7703, RTip{}, RNode{7705, 7705, RTip{}, RTip{}}}}

def t45_2285() -> RT:
  RNode{7711, 7711, RNode{7709, 7709, RTip{}, RTip{}}, RNode{7713, 7713, RTip{}, RNode{7715, 7715, RTip{}, RTip{}}}}

def t45_2286() -> RT:
  RNode{7721, 7721, RNode{7719, 7719, RTip{}, RTip{}}, RNode{7723, 7723, RTip{}, RNode{7725, 7725, RTip{}, RTip{}}}}

def t45_2287() -> RT:
  RNode{7731, 7731, RNode{7729, 7729, RTip{}, RTip{}}, RNode{7733, 7733, RTip{}, RNode{7735, 7735, RTip{}, RTip{}}}}

def t45_2288() -> RT:
  RNode{7743, 7743, RNode{7739, 7739, RTip{}, RNode{7741, 7741, RTip{}, RTip{}}}, RNode{7745, 7745, RTip{}, RNode{7747, 7747, RTip{}, RTip{}}}}

def t45_2289() -> RT:
  RNode{7753, 7753, RNode{7751, 7751, RTip{}, RTip{}}, RNode{7755, 7755, RTip{}, RNode{7757, 7757, RTip{}, RTip{}}}}

def t45_2290() -> RT:
  RNode{7765, 7765, RNode{7761, 7761, RTip{}, RNode{7763, 7763, RTip{}, RTip{}}}, RNode{7767, 7767, RTip{}, RNode{7769, 7769, RTip{}, RTip{}}}}

def t45_2291() -> RT:
  RNode{7775, 7775, RNode{7773, 7773, RTip{}, RTip{}}, RNode{7777, 7777, RTip{}, RNode{7779, 7779, RTip{}, RTip{}}}}

def t45_2292() -> RT:
  RNode{7787, 7787, RNode{7783, 7783, RTip{}, RNode{7785, 7785, RTip{}, RTip{}}}, RNode{7789, 7789, RTip{}, RNode{7791, 7791, RTip{}, RTip{}}}}

def t45_2276() -> RT:
  RNode{7707, 7707, RNode{1327, 1327, RNode{1305, 1305, RNode{1295, 1295, t45_2277(), t45_2278()}, RNode{1315, 1315, t45_2279(), t45_2280()}}, RNode{7685, 7685, RNode{7296, 7304, t45_2281(), t45_2282()}, RNode{7695, 7695, t45_2283(), t45_2284()}}}, RNode{7749, 7749, RNode{7727, 7727, RNode{7717, 7717, t45_2285(), t45_2286()}, RNode{7737, 7737, t45_2287(), t45_2288()}}, RNode{7771, 7771, RNode{7759, 7759, t45_2289(), t45_2290()}, RNode{7781, 7781, t45_2291(), t45_2292()}}}}

def t45_2294() -> RT:
  RNode{7797, 7797, RNode{7795, 7795, RTip{}, RTip{}}, RNode{7799, 7799, RTip{}, RNode{7801, 7801, RTip{}, RTip{}}}}

def t45_2295() -> RT:
  RNode{7807, 7807, RNode{7805, 7805, RTip{}, RTip{}}, RNode{7809, 7809, RTip{}, RNode{7811, 7811, RTip{}, RTip{}}}}

def t45_2296() -> RT:
  RNode{7817, 7817, RNode{7815, 7815, RTip{}, RTip{}}, RNode{7819, 7819, RTip{}, RNode{7821, 7821, RTip{}, RTip{}}}}

def t45_2297() -> RT:
  RNode{7829, 7837, RNode{7825, 7825, RTip{}, RNode{7827, 7827, RTip{}, RTip{}}}, RNode{7839, 7839, RTip{}, RNode{7841, 7841, RTip{}, RTip{}}}}

def t45_2298() -> RT:
  RNode{7847, 7847, RNode{7845, 7845, RTip{}, RTip{}}, RNode{7849, 7849, RTip{}, RNode{7851, 7851, RTip{}, RTip{}}}}

def t45_2299() -> RT:
  RNode{7857, 7857, RNode{7855, 7855, RTip{}, RTip{}}, RNode{7859, 7859, RTip{}, RNode{7861, 7861, RTip{}, RTip{}}}}

def t45_2300() -> RT:
  RNode{7867, 7867, RNode{7865, 7865, RTip{}, RTip{}}, RNode{7869, 7869, RTip{}, RNode{7871, 7871, RTip{}, RTip{}}}}

def t45_2301() -> RT:
  RNode{7879, 7879, RNode{7875, 7875, RTip{}, RNode{7877, 7877, RTip{}, RTip{}}}, RNode{7881, 7881, RTip{}, RNode{7883, 7883, RTip{}, RTip{}}}}

def t45_2302() -> RT:
  RNode{7889, 7889, RNode{7887, 7887, RTip{}, RTip{}}, RNode{7891, 7891, RTip{}, RNode{7893, 7893, RTip{}, RTip{}}}}

def t45_2303() -> RT:
  RNode{7899, 7899, RNode{7897, 7897, RTip{}, RTip{}}, RNode{7901, 7901, RTip{}, RNode{7903, 7903, RTip{}, RTip{}}}}

def t45_2304() -> RT:
  RNode{7909, 7909, RNode{7907, 7907, RTip{}, RTip{}}, RNode{7911, 7911, RTip{}, RNode{7913, 7913, RTip{}, RTip{}}}}

def t45_2305() -> RT:
  RNode{7921, 7921, RNode{7917, 7917, RTip{}, RNode{7919, 7919, RTip{}, RTip{}}}, RNode{7923, 7923, RTip{}, RNode{7925, 7925, RTip{}, RTip{}}}}

def t45_2306() -> RT:
  RNode{7931, 7931, RNode{7929, 7929, RTip{}, RTip{}}, RNode{7933, 7933, RTip{}, RNode{7935, 7943, RTip{}, RTip{}}}}

def t45_2307() -> RT:
  RNode{7984, 7991, RNode{7968, 7975, RTip{}, RTip{}}, RNode{8000, 8005, RTip{}, RNode{8016, 8023, RTip{}, RTip{}}}}

def t45_2308() -> RT:
  RNode{8064, 8071, RNode{8048, 8061, RTip{}, RTip{}}, RNode{8080, 8087, RTip{}, RNode{8096, 8103, RTip{}, RTip{}}}}

def t45_2309() -> RT:
  RNode{8130, 8132, RNode{8118, 8119, RTip{}, RNode{8126, 8126, RTip{}, RTip{}}}, RNode{8134, 8135, RTip{}, RNode{8144, 8147, RTip{}, RTip{}}}}

def t45_2293() -> RT:
  RNode{7885, 7885, RNode{7843, 7843, RNode{7813, 7813, RNode{7803, 7803, t45_2294(), t45_2295()}, RNode{7823, 7823, t45_2296(), t45_2297()}}, RNode{7863, 7863, RNode{7853, 7853, t45_2298(), t45_2299()}, RNode{7873, 7873, t45_2300(), t45_2301()}}}, RNode{7927, 7927, RNode{7905, 7905, RNode{7895, 7895, t45_2302(), t45_2303()}, RNode{7915, 7915, t45_2304(), t45_2305()}}, RNode{8032, 8039, RNode{7952, 7957, t45_2306(), t45_2307()}, RNode{8112, 8116, t45_2308(), t45_2309()}}}}

def t45_2311() -> RT:
  RNode{8178, 8180, RNode{8160, 8167, RTip{}, RTip{}}, RNode{8182, 8183, RTip{}, RNode{8305, 8305, RTip{}, RTip{}}}}

def t45_2312() -> RT:
  RNode{8458, 8458, RNode{8336, 8348, RTip{}, RTip{}}, RNode{8462, 8463, RTip{}, RNode{8467, 8467, RTip{}, RTip{}}}}

def t45_2313() -> RT:
  RNode{8505, 8505, RNode{8500, 8500, RTip{}, RTip{}}, RNode{8508, 8509, RTip{}, RNode{8518, 8521, RTip{}, RTip{}}}}

def t45_2314() -> RT:
  RNode{9424, 9449, RNode{8560, 8575, RTip{}, RNode{8580, 8580, RTip{}, RTip{}}}, RNode{11312, 11359, RTip{}, RNode{11361, 11361, RTip{}, RTip{}}}}

def t45_2315() -> RT:
  RNode{11370, 11370, RNode{11368, 11368, RTip{}, RTip{}}, RNode{11372, 11372, RTip{}, RNode{11377, 11377, RTip{}, RTip{}}}}

def t45_2316() -> RT:
  RNode{11393, 11393, RNode{11382, 11389, RTip{}, RTip{}}, RNode{11395, 11395, RTip{}, RNode{11397, 11397, RTip{}, RTip{}}}}

def t45_2317() -> RT:
  RNode{11403, 11403, RNode{11401, 11401, RTip{}, RTip{}}, RNode{11405, 11405, RTip{}, RNode{11407, 11407, RTip{}, RTip{}}}}

def t45_2318() -> RT:
  RNode{11415, 11415, RNode{11411, 11411, RTip{}, RNode{11413, 11413, RTip{}, RTip{}}}, RNode{11417, 11417, RTip{}, RNode{11419, 11419, RTip{}, RTip{}}}}

def t45_2319() -> RT:
  RNode{11425, 11425, RNode{11423, 11423, RTip{}, RTip{}}, RNode{11427, 11427, RTip{}, RNode{11429, 11429, RTip{}, RTip{}}}}

def t45_2320() -> RT:
  RNode{11435, 11435, RNode{11433, 11433, RTip{}, RTip{}}, RNode{11437, 11437, RTip{}, RNode{11439, 11439, RTip{}, RTip{}}}}

def t45_2321() -> RT:
  RNode{11445, 11445, RNode{11443, 11443, RTip{}, RTip{}}, RNode{11447, 11447, RTip{}, RNode{11449, 11449, RTip{}, RTip{}}}}

def t45_2322() -> RT:
  RNode{11457, 11457, RNode{11453, 11453, RTip{}, RNode{11455, 11455, RTip{}, RTip{}}}, RNode{11459, 11459, RTip{}, RNode{11461, 11461, RTip{}, RTip{}}}}

def t45_2323() -> RT:
  RNode{11467, 11467, RNode{11465, 11465, RTip{}, RTip{}}, RNode{11469, 11469, RTip{}, RNode{11471, 11471, RTip{}, RTip{}}}}

def t45_2324() -> RT:
  RNode{11479, 11479, RNode{11475, 11475, RTip{}, RNode{11477, 11477, RTip{}, RTip{}}}, RNode{11481, 11481, RTip{}, RNode{11483, 11483, RTip{}, RTip{}}}}

def t45_2325() -> RT:
  RNode{11489, 11489, RNode{11487, 11487, RTip{}, RTip{}}, RNode{11491, 11492, RTip{}, RNode{11500, 11500, RTip{}, RTip{}}}}

def t45_2326() -> RT:
  RNode{11559, 11559, RNode{11507, 11507, RTip{}, RNode{11520, 11557, RTip{}, RTip{}}}, RNode{11565, 11565, RTip{}, RNode{42561, 42561, RTip{}, RTip{}}}}

def t45_2310() -> RT:
  RNode{11421, 11421, RNode{11365, 11366, RNode{8495, 8495, RNode{8319, 8319, t45_2311(), t45_2312()}, RNode{8526, 8526, t45_2313(), t45_2314()}}, RNode{11399, 11399, RNode{11379, 11380, t45_2315(), t45_2316()}, RNode{11409, 11409, t45_2317(), t45_2318()}}}, RNode{11463, 11463, RNode{11441, 11441, RNode{11431, 11431, t45_2319(), t45_2320()}, RNode{11451, 11451, t45_2321(), t45_2322()}}, RNode{11485, 11485, RNode{11473, 11473, t45_2323(), t45_2324()}, RNode{11502, 11502, t45_2325(), t45_2326()}}}}

def t45_2328() -> RT:
  RNode{42567, 42567, RNode{42565, 42565, RTip{}, RTip{}}, RNode{42569, 42569, RTip{}, RNode{42571, 42571, RTip{}, RTip{}}}}

def t45_2329() -> RT:
  RNode{42577, 42577, RNode{42575, 42575, RTip{}, RTip{}}, RNode{42579, 42579, RTip{}, RNode{42581, 42581, RTip{}, RTip{}}}}

def t45_2330() -> RT:
  RNode{42587, 42587, RNode{42585, 42585, RTip{}, RTip{}}, RNode{42589, 42589, RTip{}, RNode{42591, 42591, RTip{}, RTip{}}}}

def t45_2331() -> RT:
  RNode{42599, 42599, RNode{42595, 42595, RTip{}, RNode{42597, 42597, RTip{}, RTip{}}}, RNode{42601, 42601, RTip{}, RNode{42603, 42603, RTip{}, RTip{}}}}

def t45_2332() -> RT:
  RNode{42627, 42627, RNode{42625, 42625, RTip{}, RTip{}}, RNode{42629, 42629, RTip{}, RNode{42631, 42631, RTip{}, RTip{}}}}

def t45_2333() -> RT:
  RNode{42637, 42637, RNode{42635, 42635, RTip{}, RTip{}}, RNode{42639, 42639, RTip{}, RNode{42641, 42641, RTip{}, RTip{}}}}

def t45_2334() -> RT:
  RNode{42647, 42647, RNode{42645, 42645, RTip{}, RTip{}}, RNode{42649, 42649, RTip{}, RNode{42651, 42653, RTip{}, RTip{}}}}

def t45_2335() -> RT:
  RNode{42793, 42793, RNode{42789, 42789, RTip{}, RNode{42791, 42791, RTip{}, RTip{}}}, RNode{42795, 42795, RTip{}, RNode{42797, 42797, RTip{}, RTip{}}}}

def t45_2336() -> RT:
  RNode{42805, 42805, RNode{42803, 42803, RTip{}, RTip{}}, RNode{42807, 42807, RTip{}, RNode{42809, 42809, RTip{}, RTip{}}}}

def t45_2337() -> RT:
  RNode{42815, 42815, RNode{42813, 42813, RTip{}, RTip{}}, RNode{42817, 42817, RTip{}, RNode{42819, 42819, RTip{}, RTip{}}}}

def t45_2338() -> RT:
  RNode{42825, 42825, RNode{42823, 42823, RTip{}, RTip{}}, RNode{42827, 42827, RTip{}, RNode{42829, 42829, RTip{}, RTip{}}}}

def t45_2339() -> RT:
  RNode{42837, 42837, RNode{42833, 42833, RTip{}, RNode{42835, 42835, RTip{}, RTip{}}}, RNode{42839, 42839, RTip{}, RNode{42841, 42841, RTip{}, RTip{}}}}

def t45_2340() -> RT:
  RNode{42847, 42847, RNode{42845, 42845, RTip{}, RTip{}}, RNode{42849, 42849, RTip{}, RNode{42851, 42851, RTip{}, RTip{}}}}

def t45_2341() -> RT:
  RNode{42857, 42857, RNode{42855, 42855, RTip{}, RTip{}}, RNode{42859, 42859, RTip{}, RNode{42861, 42861, RTip{}, RTip{}}}}

def t45_2342() -> RT:
  RNode{42876, 42876, RNode{42874, 42874, RTip{}, RTip{}}, RNode{42879, 42879, RTip{}, RNode{42881, 42881, RTip{}, RTip{}}}}

def t45_2343() -> RT:
  RNode{42892, 42892, RNode{42885, 42885, RTip{}, RNode{42887, 42887, RTip{}, RTip{}}}, RNode{42894, 42894, RTip{}, RNode{42897, 42897, RTip{}, RTip{}}}}

def t45_2327() -> RT:
  RNode{42799, 42801, RNode{42605, 42605, RNode{42583, 42583, RNode{42573, 42573, t45_2328(), t45_2329()}, RNode{42593, 42593, t45_2330(), t45_2331()}}, RNode{42643, 42643, RNode{42633, 42633, t45_2332(), t45_2333()}, RNode{42787, 42787, t45_2334(), t45_2335()}}}, RNode{42843, 42843, RNode{42821, 42821, RNode{42811, 42811, t45_2336(), t45_2337()}, RNode{42831, 42831, t45_2338(), t45_2339()}}, RNode{42863, 42872, RNode{42853, 42853, t45_2340(), t45_2341()}, RNode{42883, 42883, t45_2342(), t45_2343()}}}}

def t45_2345() -> RT:
  RNode{42905, 42905, RNode{42903, 42903, RTip{}, RTip{}}, RNode{42907, 42907, RTip{}, RNode{42909, 42909, RTip{}, RTip{}}}}

def t45_2346() -> RT:
  RNode{42915, 42915, RNode{42913, 42913, RTip{}, RTip{}}, RNode{42917, 42917, RTip{}, RNode{42919, 42919, RTip{}, RTip{}}}}

def t45_2347() -> RT:
  RNode{42933, 42933, RNode{42927, 42927, RTip{}, RTip{}}, RNode{42935, 42935, RTip{}, RNode{42937, 42937, RTip{}, RTip{}}}}

def t45_2348() -> RT:
  RNode{42945, 42945, RNode{42941, 42941, RTip{}, RNode{42943, 42943, RTip{}, RTip{}}}, RNode{42947, 42947, RTip{}, RNode{42952, 42952, RTip{}, RTip{}}}}

def t45_2349() -> RT:
  RNode{42961, 42961, RNode{42957, 42957, RTip{}, RTip{}}, RNode{42963, 42963, RTip{}, RNode{42965, 42965, RTip{}, RTip{}}}}

def t45_2350() -> RT:
  RNode{42971, 42971, RNode{42969, 42969, RTip{}, RTip{}}, RNode{42994, 42996, RTip{}, RNode{42998, 42998, RTip{}, RTip{}}}}

def t45_2351() -> RT:
  RNode{43868, 43881, RNode{43824, 43866, RTip{}, RTip{}}, RNode{43888, 43967, RTip{}, RNode{64256, 64262, RTip{}, RTip{}}}}

def t45_2352() -> RT:
  RNode{66776, 66811, RNode{65345, 65370, RTip{}, RNode{66600, 66639, RTip{}, RTip{}}}, RNode{66967, 66977, RTip{}, RNode{66979, 66993, RTip{}, RTip{}}}}

def t45_2353() -> RT:
  RNode{67456, 67456, RNode{67003, 67004, RTip{}, RTip{}}, RNode{67459, 67461, RTip{}, RNode{67463, 67504, RTip{}, RTip{}}}}

def t45_2354() -> RT:
  RNode{68976, 68997, RNode{68800, 68850, RTip{}, RTip{}}, RNode{71872, 71903, RTip{}, RNode{93792, 93823, RTip{}, RTip{}}}}

def t45_2355() -> RT:
  RNode{119894, 119911, RNode{119886, 119892, RTip{}, RTip{}}, RNode{119938, 119963, RTip{}, RNode{119990, 119993, RTip{}, RTip{}}}}

def t45_2356() -> RT:
  RNode{120042, 120067, RNode{119997, 120003, RTip{}, RNode{120005, 120015, RTip{}, RTip{}}}, RNode{120094, 120119, RTip{}, RNode{120146, 120171, RTip{}, RTip{}}}}

def t45_2357() -> RT:
  RNode{120302, 120327, RNode{120250, 120275, RTip{}, RTip{}}, RNode{120354, 120379, RTip{}, RNode{120406, 120431, RTip{}, RTip{}}}}

def t45_2358() -> RT:
  RNode{120572, 120596, RNode{120514, 120538, RTip{}, RNode{120540, 120545, RTip{}, RTip{}}}, RNode{120598, 120603, RTip{}, RNode{120630, 120654, RTip{}, RTip{}}}}

def t45_2359() -> RT:
  RNode{120714, 120719, RNode{120688, 120712, RTip{}, RTip{}}, RNode{120746, 120770, RTip{}, RNode{120772, 120777, RTip{}, RTip{}}}}

def t45_2360() -> RT:
  RNode{122661, 122666, RNode{122624, 122633, RTip{}, RNode{122635, 122654, RTip{}, RTip{}}}, RNode{122928, 122989, RTip{}, RNode{125218, 125251, RTip{}, RTip{}}}}

def t45_2344() -> RT:
  RNode{66995, 67001, RNode{42954, 42954, RNode{42921, 42921, RNode{42911, 42911, t45_2345(), t45_2346()}, RNode{42939, 42939, t45_2347(), t45_2348()}}, RNode{43000, 43002, RNode{42967, 42967, t45_2349(), t45_2350()}, RNode{64275, 64279, t45_2351(), t45_2352()}}}, RNode{120198, 120223, RNode{119834, 119859, RNode{67506, 67514, t45_2353(), t45_2354()}, RNode{119995, 119995, t45_2355(), t45_2356()}}, RNode{120656, 120661, RNode{120458, 120485, t45_2357(), t45_2358()}, RNode{120779, 120779, t45_2359(), t45_2360()}}}}

def t45() -> RT:
  RNode{7793, 7793, RNode{1003, 1003, RNode{436, 436, t45_2225(), t45_2242()}, RNode{1285, 1285, t45_2259(), t45_2276()}}, RNode{42563, 42563, RNode{8150, 8151, t45_2293(), t45_2310()}, RNode{42899, 42901, t45_2327(), t45_2344()}}}

def t45io_2362() -> RT:
  RNode{248, 303, RTip{}, RTip{}}

def t45io_2363() -> RT:
  RNode{704, 705, RTip{}, RTip{}}

def t45io_2364() -> RT:
  RNode{890, 893, RTip{}, RTip{}}

def t45io_2361() -> RT:
  RNode{305, 442, RNode{181, 181, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RTip{}}}, RNode{192, 214, RNode{186, 186, RTip{}, RTip{}}, RNode{216, 246, RTip{}, t45io_2362()}}}, RNode{736, 740, RNode{452, 659, RNode{444, 447, RTip{}, RTip{}}, RNode{661, 696, RTip{}, t45io_2363()}}, RNode{880, 883, RNode{837, 837, RTip{}, RTip{}}, RNode{886, 887, RTip{}, t45io_2364()}}}}

def t45io_2366() -> RT:
  RNode{1162, 1327, RTip{}, RTip{}}

def t45io_2367() -> RT:
  RNode{4301, 4301, RTip{}, RTip{}}

def t45io_2368() -> RT:
  RNode{7296, 7306, RTip{}, RTip{}}

def t45io_2365() -> RT:
  RNode{1329, 1366, RNode{910, 929, RNode{904, 906, RNode{902, 902, RTip{}, RTip{}}, RNode{908, 908, RTip{}, RTip{}}}, RNode{981, 1013, RNode{931, 977, RTip{}, RTip{}}, RNode{1015, 1153, RTip{}, t45io_2366()}}}, RNode{4304, 4346, RNode{4256, 4293, RNode{1376, 1416, RTip{}, RTip{}}, RNode{4295, 4295, RTip{}, t45io_2367()}}, RNode{5024, 5109, RNode{4348, 4351, RTip{}, RTip{}}, RNode{5112, 5117, RTip{}, t45io_2368()}}}}

def t45io_2370() -> RT:
  RNode{8025, 8025, RTip{}, RTip{}}

def t45io_2371() -> RT:
  RNode{8118, 8124, RTip{}, RTip{}}

def t45io_2372() -> RT:
  RNode{8150, 8155, RTip{}, RTip{}}

def t45io_2369() -> RT:
  RNode{8027, 8027, RNode{7960, 7965, RNode{7424, 7615, RNode{7357, 7359, RTip{}, RTip{}}, RNode{7680, 7957, RTip{}, RTip{}}}, RNode{8008, 8013, RNode{7968, 8005, RTip{}, RTip{}}, RNode{8016, 8023, RTip{}, t45io_2370()}}}, RNode{8126, 8126, RNode{8031, 8061, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8064, 8116, RTip{}, t45io_2371()}}, RNode{8134, 8140, RNode{8130, 8132, RTip{}, RTip{}}, RNode{8144, 8147, RTip{}, t45io_2372()}}}}

def t45io_2374() -> RT:
  RNode{8319, 8319, RTip{}, RTip{}}

def t45io_2375() -> RT:
  RNode{8486, 8486, RTip{}, RTip{}}

def t45io_2376() -> RT:
  RNode{8505, 8505, RTip{}, RTip{}}

def t45io_2377() -> RT:
  RNode{8579, 8580, RTip{}, RTip{}}

def t45io_2373() -> RT:
  RNode{8490, 8491, RNode{8336, 8348, RNode{8182, 8188, RNode{8178, 8180, RTip{}, RTip{}}, RNode{8305, 8305, RTip{}, t45io_2374()}}, RNode{8462, 8463, RNode{8458, 8458, RTip{}, RTip{}}, RNode{8467, 8467, RTip{}, t45io_2375()}}}, RNode{8508, 8509, RNode{8498, 8498, RNode{8495, 8495, RTip{}, RTip{}}, RNode{8500, 8500, RTip{}, t45io_2376()}}, RNode{8526, 8526, RNode{8518, 8521, RTip{}, RTip{}}, RNode{8544, 8575, RTip{}, t45io_2377()}}}}

def t45io_2379() -> RT:
  RNode{42624, 42653, RTip{}, RTip{}}

def t45io_2380() -> RT:
  RNode{42963, 42963, RTip{}, RTip{}}

def t45io_2381() -> RT:
  RNode{43868, 43881, RTip{}, RTip{}}

def t45io_2378() -> RT:
  RNode{42786, 42887, RNode{11520, 11557, RNode{11499, 11502, RNode{11264, 11492, RTip{}, RTip{}}, RNode{11506, 11507, RTip{}, RTip{}}}, RNode{11565, 11565, RNode{11559, 11559, RTip{}, RTip{}}, RNode{42560, 42605, RTip{}, t45io_2379()}}}, RNode{42965, 42972, RNode{42896, 42957, RNode{42891, 42894, RTip{}, RTip{}}, RNode{42960, 42961, RTip{}, t45io_2380()}}, RNode{43000, 43002, RNode{42994, 42998, RTip{}, RTip{}}, RNode{43824, 43866, RTip{}, t45io_2381()}}}}

def t45io_2383() -> RT:
  RNode{65345, 65370, RTip{}, RTip{}}

def t45io_2384() -> RT:
  RNode{66940, 66954, RTip{}, RTip{}}

def t45io_2385() -> RT:
  RNode{66995, 67001, RTip{}, RTip{}}

def t45io_2386() -> RT:
  RNode{67506, 67514, RTip{}, RTip{}}

def t45io_2382() -> RT:
  RNode{66956, 66962, RNode{66560, 66639, RNode{64275, 64279, RNode{64256, 64262, RTip{}, RTip{}}, RNode{65313, 65338, RTip{}, t45io_2383()}}, RNode{66776, 66811, RNode{66736, 66771, RTip{}, RTip{}}, RNode{66928, 66938, RTip{}, t45io_2384()}}}, RNode{67003, 67004, RNode{66967, 66977, RNode{66964, 66965, RTip{}, RTip{}}, RNode{66979, 66993, RTip{}, t45io_2385()}}, RNode{67459, 67461, RNode{67456, 67456, RTip{}, RTip{}}, RNode{67463, 67504, RTip{}, t45io_2386()}}}}

def t45io_2388() -> RT:
  RNode{119894, 119911, RTip{}, RTip{}}

def t45io_2389() -> RT:
  RNode{120005, 120015, RTip{}, RTip{}}

def t45io_2390() -> RT:
  RNode{120250, 120275, RTip{}, RTip{}}

def t45io_2387() -> RT:
  RNode{119938, 119963, RNode{71840, 71903, RNode{68944, 68965, RNode{68800, 68850, RTip{}, RTip{}}, RNode{68976, 68997, RTip{}, RTip{}}}, RNode{119834, 119859, RNode{93760, 93823, RTip{}, RTip{}}, RNode{119886, 119892, RTip{}, t45io_2388()}}}, RNode{120042, 120067, RNode{119995, 119995, RNode{119990, 119993, RTip{}, RTip{}}, RNode{119997, 120003, RTip{}, t45io_2389()}}, RNode{120146, 120171, RNode{120094, 120119, RTip{}, RTip{}}, RNode{120198, 120223, RTip{}, t45io_2390()}}}}

def t45io_2392() -> RT:
  RNode{120514, 120538, RTip{}, RTip{}}

def t45io_2393() -> RT:
  RNode{120656, 120661, RTip{}, RTip{}}

def t45io_2394() -> RT:
  RNode{120779, 120779, RTip{}, RTip{}}

def t45io_2395() -> RT:
  RNode{125184, 125251, RTip{}, RTip{}}

def t45io_2391() -> RT:
  RNode{120688, 120712, RNode{120540, 120545, RNode{120406, 120431, RNode{120354, 120379, RTip{}, RTip{}}, RNode{120458, 120485, RTip{}, t45io_2392()}}, RNode{120598, 120603, RNode{120572, 120596, RTip{}, RTip{}}, RNode{120630, 120654, RTip{}, t45io_2393()}}}, RNode{122624, 122633, RNode{120746, 120770, RNode{120714, 120719, RTip{}, RTip{}}, RNode{120772, 120777, RTip{}, t45io_2394()}}, RNode{122661, 122666, RNode{122635, 122654, RTip{}, RTip{}}, RNode{122928, 122989, RTip{}, t45io_2395()}}}}

def t45io() -> RT:
  RNode{9398, 9449, RNode{7312, 7354, RNode{895, 895, t45io_2361(), t45io_2365()}, RNode{8160, 8172, t45io_2369(), t45io_2373()}}, RNode{68736, 68786, RNode{43888, 43967, t45io_2378(), t45io_2382()}, RNode{120302, 120327, t45io_2387(), t45io_2391()}}}

def t45no_2396() -> RT:
  RNode{428, 441, RNode{306, 311, RNode{171, 185, RNode{0, 169, RTip{}, RTip{}}, RNode{187, 304, RTip{}, RTip{}}}, RNode{330, 396, RNode{313, 328, RTip{}, RTip{}}, RNode{398, 425, RTip{}, RTip{}}}}, RNode{546, 563, RNode{447, 495, RNode{443, 445, RTip{}, RTip{}}, RNode{497, 544, RTip{}, RTip{}}}, RNode{598, 599, RNode{570, 596, RTip{}, RTip{}}, RNode{601, 601, RTip{}, RTip{}}}}}

def t45no_2397() -> RT:
  RNode{640, 640, RNode{623, 623, RNode{611, 614, RNode{608, 609, RTip{}, RTip{}}, RNode{616, 620, RTip{}, RTip{}}}, RNode{629, 629, RNode{625, 626, RTip{}, RTip{}}, RNode{637, 637, RTip{}, RTip{}}}}, RNode{660, 660, RNode{647, 652, RNode{642, 643, RTip{}, RTip{}}, RNode{658, 658, RTip{}, RTip{}}}, RNode{697, 703, RNode{669, 670, RTip{}, RTip{}}, RNode{706, 735, RTip{}, RTip{}}}}}

def t45no_2398() -> RT:
  RNode{7545, 7545, RNode{1021, 1375, RNode{913, 943, RNode{891, 911, RTip{}, RTip{}}, RNode{945, 1019, RTip{}, RTip{}}}, RNode{1417, 4347, RNode{1377, 1414, RTip{}, RTip{}}, RNode{4349, 7423, RTip{}, RTip{}}}}, RNode{7835, 7835, RNode{7566, 7566, RNode{7549, 7549, RTip{}, RTip{}}, RNode{7616, 7829, RTip{}, RTip{}}}, RNode{7840, 8015, RNode{7838, 7838, RTip{}, RTip{}}, RNode{8017, 8017, RTip{}, RTip{}}}}}

def t45no_2400() -> RT:
  RNode{8306, 8318, RTip{}, RTip{}}

def t45no_2399() -> RT:
  RNode{8136, 8145, RNode{8117, 8117, RNode{8023, 8113, RNode{8021, 8021, RTip{}, RTip{}}, RNode{8115, 8115, RTip{}, RTip{}}}, RNode{8131, 8131, RNode{8120, 8129, RTip{}, RTip{}}, RNode{8133, 8133, RTip{}, RTip{}}}}, RNode{8168, 8177, RNode{8152, 8161, RNode{8148, 8149, RTip{}, RTip{}}, RNode{8165, 8165, RTip{}, RTip{}}}, RNode{8181, 8181, RNode{8179, 8179, RTip{}, RTip{}}, RNode{8184, 8304, RTip{}, t45no_2400()}}}}

def t45no_2401() -> RT:
  RNode{8510, 8517, RNode{8468, 8494, RNode{8459, 8461, RNode{8349, 8457, RTip{}, RTip{}}, RNode{8464, 8466, RTip{}, RTip{}}}, RNode{8501, 8504, RNode{8496, 8499, RTip{}, RTip{}}, RNode{8506, 8507, RTip{}, RTip{}}}}, RNode{11390, 11491, RNode{11378, 11379, RNode{8522, 11376, RTip{}, RTip{}}, RNode{11381, 11382, RTip{}, RTip{}}}, RNode{42654, 42799, RNode{11493, 42651, RTip{}, RTip{}}, RNode{42802, 42863, RTip{}, RTip{}}}}}

def t45no_2402() -> RT:
  RNode{43859, 43859, RNode{42964, 42964, RNode{42902, 42926, RNode{42895, 42900, RTip{}, RTip{}}, RNode{42928, 42962, RTip{}, RTip{}}}, RNode{42997, 42999, RNode{42966, 42993, RTip{}, RTip{}}, RNode{43003, 43823, RTip{}, RTip{}}}}, RNode{64280, 67455, RNode{43882, 64255, RNode{43867, 43867, RTip{}, RTip{}}, RNode{64263, 64274, RTip{}, RTip{}}}, RNode{67462, 67462, RNode{67457, 67458, RTip{}, RTip{}}, RNode{67505, 67505, RTip{}, RTip{}}}}}

def t45no_2403() -> RT:
  RNode{120016, 120041, RNode{119964, 119989, RNode{119893, 119893, RNode{119860, 119885, RTip{}, RTip{}}, RNode{119912, 119937, RTip{}, RTip{}}}, RNode{119996, 119996, RNode{119994, 119994, RTip{}, RTip{}}, RNode{120004, 120004, RTip{}, RTip{}}}}, RNode{120224, 120249, RNode{120120, 120145, RNode{120068, 120093, RTip{}, RTip{}}, RNode{120172, 120197, RTip{}, RTip{}}}, RNode{120328, 120353, RNode{120276, 120301, RTip{}, RTip{}}, RNode{120380, 120405, RTip{}, RTip{}}}}}

def t45no_2405() -> RT:
  RNode{122990, 1114111, RTip{}, RTip{}}

def t45no_2404() -> RT:
  RNode{120713, 120713, RNode{120597, 120597, RNode{120539, 120539, RNode{120486, 120513, RTip{}, RTip{}}, RNode{120546, 120571, RTip{}, RTip{}}}, RNode{120655, 120655, RNode{120604, 120629, RTip{}, RTip{}}, RNode{120662, 120687, RTip{}, RTip{}}}}, RNode{120780, 122623, RNode{120771, 120771, RNode{120720, 120745, RTip{}, RTip{}}, RNode{120778, 120778, RTip{}, RTip{}}}, RNode{122655, 122660, RNode{122634, 122634, RTip{}, RTip{}}, RNode{122667, 122927, RTip{}, t45no_2405()}}}}

def t45no() -> RT:
  RNode{8320, 8335, RNode{741, 889, RNode{603, 604, t45no_2396(), t45no_2397()}, RNode{8019, 8019, t45no_2398(), t45no_2399()}}, RNode{67515, 119833, RNode{42873, 42893, t45no_2401(), t45no_2402()}, RNode{120432, 120457, t45no_2403(), t45no_2404()}}}

def up_45(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t45(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t45io(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t45no(), False{}, RTip{}, RTip{}}

# \p{Emoji}: 150 ranges
def t46_2407() -> RT:
  RNode{8482, 8482, RTip{}, RTip{}}

def t46_2408() -> RT:
  RNode{9410, 9410, RTip{}, RTip{}}

def t46_2406() -> RT:
  RNode{8505, 8505, RNode{169, 169, RNode{42, 42, RNode{35, 35, RTip{}, RTip{}}, RNode{48, 57, RTip{}, RTip{}}}, RNode{8252, 8252, RNode{174, 174, RTip{}, RTip{}}, RNode{8265, 8265, RTip{}, t46_2407()}}}, RNode{9000, 9000, RNode{8617, 8618, RNode{8596, 8601, RTip{}, RTip{}}, RNode{8986, 8987, RTip{}, RTip{}}}, RNode{9193, 9203, RNode{9167, 9167, RTip{}, RTip{}}, RNode{9208, 9210, RTip{}, t46_2408()}}}}

def t46_2410() -> RT:
  RNode{9752, 9752, RTip{}, RTip{}}

def t46_2411() -> RT:
  RNode{9770, 9770, RTip{}, RTip{}}

def t46_2412() -> RT:
  RNode{9800, 9811, RTip{}, RTip{}}

def t46_2409() -> RT:
  RNode{9757, 9757, RNode{9728, 9732, RNode{9664, 9664, RNode{9654, 9654, RTip{}, RTip{}}, RNode{9723, 9726, RTip{}, RTip{}}}, RNode{9745, 9745, RNode{9742, 9742, RTip{}, RTip{}}, RNode{9748, 9749, RTip{}, t46_2410()}}}, RNode{9774, 9775, RNode{9762, 9763, RNode{9760, 9760, RTip{}, RTip{}}, RNode{9766, 9766, RTip{}, t46_2411()}}, RNode{9792, 9792, RNode{9784, 9786, RTip{}, RTip{}}, RNode{9794, 9794, RTip{}, t46_2412()}}}}

def t46_2414() -> RT:
  RNode{9883, 9884, RTip{}, RTip{}}

def t46_2415() -> RT:
  RNode{9917, 9918, RTip{}, RTip{}}

def t46_2416() -> RT:
  RNode{9939, 9940, RTip{}, RTip{}}

def t46_2413() -> RT:
  RNode{9888, 9889, RNode{9851, 9851, RNode{9829, 9830, RNode{9827, 9827, RTip{}, RTip{}}, RNode{9832, 9832, RTip{}, RTip{}}}, RNode{9874, 9879, RNode{9854, 9855, RTip{}, RTip{}}, RNode{9881, 9881, RTip{}, t46_2414()}}}, RNode{9924, 9925, RNode{9898, 9899, RNode{9895, 9895, RTip{}, RTip{}}, RNode{9904, 9905, RTip{}, t46_2415()}}, RNode{9934, 9935, RNode{9928, 9928, RTip{}, RTip{}}, RNode{9937, 9937, RTip{}, t46_2416()}}}}

def t46_2418() -> RT:
  RNode{10002, 10002, RTip{}, RTip{}}

def t46_2419() -> RT:
  RNode{10024, 10024, RTip{}, RTip{}}

def t46_2420() -> RT:
  RNode{10062, 10062, RTip{}, RTip{}}

def t46_2417() -> RT:
  RNode{10004, 10004, RNode{9986, 9986, RNode{9975, 9978, RNode{9968, 9973, RTip{}, RTip{}}, RNode{9981, 9981, RTip{}, RTip{}}}, RNode{9992, 9997, RNode{9989, 9989, RTip{}, RTip{}}, RNode{9999, 9999, RTip{}, t46_2418()}}}, RNode{10035, 10036, RNode{10013, 10013, RNode{10006, 10006, RTip{}, RTip{}}, RNode{10017, 10017, RTip{}, t46_2419()}}, RNode{10055, 10055, RNode{10052, 10052, RTip{}, RTip{}}, RNode{10060, 10060, RTip{}, t46_2420()}}}}

def t46_2422() -> RT:
  RNode{11013, 11015, RTip{}, RTip{}}

def t46_2423() -> RT:
  RNode{12349, 12349, RTip{}, RTip{}}

def t46_2424() -> RT:
  RNode{127344, 127345, RTip{}, RTip{}}

def t46_2421() -> RT:
  RNode{11035, 11036, RNode{10145, 10145, RNode{10083, 10084, RNode{10071, 10071, RTip{}, RTip{}}, RNode{10133, 10135, RTip{}, RTip{}}}, RNode{10175, 10175, RNode{10160, 10160, RTip{}, RTip{}}, RNode{10548, 10549, RTip{}, t46_2422()}}}, RNode{12951, 12951, RNode{11093, 11093, RNode{11088, 11088, RTip{}, RTip{}}, RNode{12336, 12336, RTip{}, t46_2423()}}, RNode{126980, 126980, RNode{12953, 12953, RTip{}, RTip{}}, RNode{127183, 127183, RTip{}, t46_2424()}}}}

def t46_2426() -> RT:
  RNode{127568, 127569, RTip{}, RTip{}}

def t46_2427() -> RT:
  RNode{127902, 127984, RTip{}, RTip{}}

def t46_2428() -> RT:
  RNode{128336, 128359, RTip{}, RTip{}}

def t46_2425() -> RT:
  RNode{127744, 127777, RNode{127489, 127490, RNode{127377, 127386, RNode{127374, 127374, RTip{}, RTip{}}, RNode{127462, 127487, RTip{}, RTip{}}}, RNode{127535, 127535, RNode{127514, 127514, RTip{}, RTip{}}, RNode{127538, 127546, RTip{}, t46_2426()}}}, RNode{127987, 127989, RNode{127894, 127895, RNode{127780, 127891, RTip{}, RTip{}}, RNode{127897, 127899, RTip{}, t46_2427()}}, RNode{128255, 128317, RNode{127991, 128253, RTip{}, RTip{}}, RNode{128329, 128334, RTip{}, t46_2428()}}}}

def t46_2430() -> RT:
  RNode{128433, 128434, RTip{}, RTip{}}

def t46_2431() -> RT:
  RNode{128481, 128481, RTip{}, RTip{}}

def t46_2432() -> RT:
  RNode{128506, 128591, RTip{}, RTip{}}

def t46_2429() -> RT:
  RNode{128444, 128444, RNode{128400, 128400, RNode{128391, 128391, RNode{128371, 128378, RTip{}, RTip{}}, RNode{128394, 128397, RTip{}, RTip{}}}, RNode{128420, 128421, RNode{128405, 128406, RTip{}, RTip{}}, RNode{128424, 128424, RTip{}, t46_2430()}}}, RNode{128483, 128483, RNode{128465, 128467, RNode{128450, 128452, RTip{}, RTip{}}, RNode{128476, 128478, RTip{}, t46_2431()}}, RNode{128495, 128495, RNode{128488, 128488, RTip{}, RTip{}}, RNode{128499, 128499, RTip{}, t46_2432()}}}}

def t46_2434() -> RT:
  RNode{128992, 129003, RTip{}, RTip{}}

def t46_2435() -> RT:
  RNode{129648, 129660, RTip{}, RTip{}}

def t46_2436() -> RT:
  RNode{129776, 129784, RTip{}, RTip{}}

def t46_2433() -> RT:
  RNode{129008, 129008, RNode{128745, 128745, RNode{128725, 128727, RNode{128715, 128722, RTip{}, RTip{}}, RNode{128732, 128741, RTip{}, RTip{}}}, RNode{128752, 128752, RNode{128747, 128748, RTip{}, RTip{}}, RNode{128755, 128764, RTip{}, t46_2434()}}}, RNode{129664, 129673, RNode{129340, 129349, RNode{129292, 129338, RTip{}, RTip{}}, RNode{129351, 129535, RTip{}, t46_2435()}}, RNode{129742, 129756, RNode{129679, 129734, RTip{}, RTip{}}, RNode{129759, 129769, RTip{}, t46_2436()}}}}

def t46() -> RT:
  RNode{10067, 10069, RNode{9823, 9824, RNode{9642, 9643, t46_2406(), t46_2409()}, RNode{9961, 9962, t46_2413(), t46_2417()}}, RNode{128367, 128368, RNode{127358, 127359, t46_2421(), t46_2425()}, RNode{128640, 128709, t46_2429(), t46_2433()}}}

def t46ia() -> RT:
  RNode{9436, 9436, RTip{}, RTip{}}

def t46na() -> RT:
  RNode{9410, 9410, RTip{}, RTip{}}

def up_46(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t46(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t46(), False{}, t46ia(), RTip{}}
        case True{}:
          UP{t46(), True{}, t46na(), RTip{}}

# \p{Emoji_Presentation}: 80 ranges
def t47_2437() -> RT:
  RNode{9725, 9726, RNode{9193, 9196, RNode{8986, 8987, RTip{}, RTip{}}, RNode{9200, 9200, RTip{}, RNode{9203, 9203, RTip{}, RTip{}}}}, RNode{9800, 9811, RNode{9748, 9749, RTip{}, RTip{}}, RNode{9855, 9855, RTip{}, RNode{9875, 9875, RTip{}, RTip{}}}}}

def t47_2438() -> RT:
  RNode{9940, 9940, RNode{9917, 9918, RNode{9898, 9899, RTip{}, RTip{}}, RNode{9924, 9925, RTip{}, RNode{9934, 9934, RTip{}, RTip{}}}}, RNode{9970, 9971, RNode{9962, 9962, RTip{}, RTip{}}, RNode{9973, 9973, RTip{}, RNode{9978, 9978, RTip{}, RTip{}}}}}

def t47_2439() -> RT:
  RNode{10062, 10062, RNode{9994, 9995, RNode{9989, 9989, RTip{}, RTip{}}, RNode{10024, 10024, RTip{}, RNode{10060, 10060, RTip{}, RTip{}}}}, RNode{10071, 10071, RNode{10067, 10069, RTip{}, RTip{}}, RNode{10133, 10135, RTip{}, RNode{10160, 10160, RTip{}, RTip{}}}}}

def t47_2440() -> RT:
  RNode{127183, 127183, RNode{11088, 11088, RNode{11035, 11036, RTip{}, RTip{}}, RNode{11093, 11093, RTip{}, RNode{126980, 126980, RTip{}, RTip{}}}}, RNode{127377, 127386, RNode{127374, 127374, RTip{}, RTip{}}, RNode{127462, 127487, RTip{}, RNode{127489, 127489, RTip{}, RTip{}}}}}

def t47_2441() -> RT:
  RNode{127744, 127776, RNode{127538, 127542, RNode{127535, 127535, RTip{}, RTip{}}, RNode{127544, 127546, RTip{}, RNode{127568, 127569, RTip{}, RTip{}}}}, RNode{127799, 127868, RNode{127789, 127797, RTip{}, RTip{}}, RNode{127870, 127891, RTip{}, RNode{127904, 127946, RTip{}, RTip{}}}}}

def t47_2442() -> RT:
  RNode{128066, 128252, RNode{127988, 127988, RNode{127968, 127984, RTip{}, RTip{}}, RNode{127992, 128062, RTip{}, RNode{128064, 128064, RTip{}, RTip{}}}}, RNode{128331, 128334, RNode{128255, 128317, RTip{}, RTip{}}, RNode{128336, 128359, RTip{}, RNode{128378, 128378, RTip{}, RTip{}}}}}

def t47_2443() -> RT:
  RNode{128720, 128722, RNode{128507, 128591, RNode{128420, 128420, RTip{}, RTip{}}, RNode{128640, 128709, RTip{}, RNode{128716, 128716, RTip{}, RTip{}}}}, RNode{128732, 128735, RNode{128725, 128727, RTip{}, RTip{}}, RNode{128747, 128748, RTip{}, RNode{128756, 128764, RTip{}, RTip{}}}}}

def t47_2444() -> RT:
  RNode{129648, 129660, RNode{129292, 129338, RNode{129008, 129008, RTip{}, RTip{}}, RNode{129340, 129349, RTip{}, RNode{129351, 129535, RTip{}, RTip{}}}}, RNode{129742, 129756, RNode{129664, 129673, RTip{}, RNode{129679, 129734, RTip{}, RTip{}}}, RNode{129759, 129769, RTip{}, RNode{129776, 129784, RTip{}, RTip{}}}}}

def t47() -> RT:
  RNode{127514, 127514, RNode{9981, 9981, RNode{9889, 9889, t47_2437(), t47_2438()}, RNode{10175, 10175, t47_2439(), t47_2440()}}, RNode{128405, 128406, RNode{127951, 127955, t47_2441(), t47_2442()}, RNode{128992, 129003, t47_2443(), t47_2444()}}}

def up_47(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t47(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t47(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t47(), True{}, RTip{}, RTip{}}

# \p{Extended_Pictographic}: 78 ranges
def t48_2445() -> RT:
  RNode{8265, 8265, RNode{174, 174, RNode{169, 169, RTip{}, RTip{}}, RNode{8252, 8252, RTip{}, RTip{}}}, RNode{8505, 8505, RNode{8482, 8482, RTip{}, RTip{}}, RNode{8596, 8601, RTip{}, RNode{8617, 8618, RTip{}, RTip{}}}}}

def t48_2446() -> RT:
  RNode{9208, 9210, RNode{9096, 9096, RNode{9000, 9000, RTip{}, RTip{}}, RNode{9167, 9167, RTip{}, RNode{9193, 9203, RTip{}, RTip{}}}}, RNode{9642, 9643, RNode{9410, 9410, RTip{}, RTip{}}, RNode{9654, 9654, RTip{}, RNode{9664, 9664, RTip{}, RTip{}}}}}

def t48_2447() -> RT:
  RNode{9992, 10002, RNode{9735, 9746, RNode{9728, 9733, RTip{}, RTip{}}, RNode{9748, 9861, RTip{}, RNode{9872, 9989, RTip{}, RTip{}}}}, RNode{10006, 10006, RNode{10004, 10004, RTip{}, RTip{}}, RNode{10013, 10013, RTip{}, RNode{10017, 10017, RTip{}, RTip{}}}}}

def t48_2448() -> RT:
  RNode{10062, 10062, RNode{10052, 10052, RNode{10035, 10036, RTip{}, RTip{}}, RNode{10055, 10055, RTip{}, RNode{10060, 10060, RTip{}, RTip{}}}}, RNode{10071, 10071, RNode{10067, 10069, RTip{}, RTip{}}, RNode{10083, 10087, RTip{}, RNode{10133, 10135, RTip{}, RTip{}}}}}

def t48_2449() -> RT:
  RNode{11035, 11036, RNode{10175, 10175, RNode{10160, 10160, RTip{}, RTip{}}, RNode{10548, 10549, RTip{}, RNode{11013, 11015, RTip{}, RTip{}}}}, RNode{11093, 11093, RNode{11088, 11088, RTip{}, RTip{}}, RNode{12336, 12336, RTip{}, RNode{12349, 12349, RTip{}, RTip{}}}}}

def t48_2450() -> RT:
  RNode{127340, 127345, RNode{126976, 127231, RNode{12953, 12953, RTip{}, RTip{}}, RNode{127245, 127247, RTip{}, RNode{127279, 127279, RTip{}, RTip{}}}}, RNode{127374, 127374, RNode{127358, 127359, RTip{}, RTip{}}, RNode{127377, 127386, RTip{}, RNode{127405, 127461, RTip{}, RTip{}}}}}

def t48_2451() -> RT:
  RNode{127561, 127994, RNode{127535, 127535, RNode{127514, 127514, RTip{}, RTip{}}, RNode{127538, 127546, RTip{}, RNode{127548, 127551, RTip{}, RTip{}}}}, RNode{128326, 128591, RNode{128000, 128317, RTip{}, RTip{}}, RNode{128640, 128767, RTip{}, RNode{128884, 128895, RTip{}, RTip{}}}}}

def t48_2452() -> RT:
  RNode{129198, 129279, RNode{129096, 129103, RNode{129036, 129039, RTip{}, RTip{}}, RNode{129114, 129119, RTip{}, RNode{129160, 129167, RTip{}, RTip{}}}}, RNode{129340, 129349, RNode{129292, 129338, RTip{}, RTip{}}, RNode{129351, 129791, RTip{}, RNode{130048, 131069, RTip{}, RTip{}}}}}

def t48() -> RT:
  RNode{10145, 10145, RNode{9723, 9726, RNode{8986, 8987, t48_2445(), t48_2446()}, RNode{10024, 10024, t48_2447(), t48_2448()}}, RNode{127489, 127503, RNode{12951, 12951, t48_2449(), t48_2450()}, RNode{128981, 129023, t48_2451(), t48_2452()}}}

def t48ia() -> RT:
  RNode{9436, 9436, RTip{}, RTip{}}

def t48na() -> RT:
  RNode{9410, 9410, RTip{}, RTip{}}

def up_48(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t48(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t48(), False{}, t48ia(), RTip{}}
        case True{}:
          UP{t48(), True{}, t48na(), RTip{}}

# \p{Emoji_Modifier}: 1 ranges
def t49() -> RT:
  RNode{127995, 127999, RTip{}, RTip{}}

def up_49(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t49(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t49(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t49(), True{}, RTip{}, RTip{}}

# \p{Emoji_Modifier_Base}: 40 ranges
def t50_2453() -> RT:
  RNode{9977, 9977, RNode{9757, 9757, RTip{}, RTip{}}, RNode{9994, 9997, RTip{}, RNode{127877, 127877, RTip{}, RTip{}}}}

def t50_2454() -> RT:
  RNode{127946, 127948, RNode{127943, 127943, RTip{}, RTip{}}, RNode{128066, 128067, RTip{}, RNode{128070, 128080, RTip{}, RTip{}}}}

def t50_2455() -> RT:
  RNode{128129, 128131, RNode{128124, 128124, RTip{}, RTip{}}, RNode{128133, 128135, RTip{}, RNode{128143, 128143, RTip{}, RTip{}}}}

def t50_2456() -> RT:
  RNode{128372, 128373, RNode{128170, 128170, RTip{}, RTip{}}, RNode{128378, 128378, RTip{}, RNode{128400, 128400, RTip{}, RTip{}}}}

def t50_2457() -> RT:
  RNode{128587, 128591, RNode{128581, 128583, RTip{}, RTip{}}, RNode{128675, 128675, RTip{}, RNode{128692, 128694, RTip{}, RTip{}}}}

def t50_2458() -> RT:
  RNode{129292, 129292, RNode{128716, 128716, RTip{}, RTip{}}, RNode{129295, 129295, RTip{}, RNode{129304, 129311, RTip{}, RTip{}}}}

def t50_2459() -> RT:
  RNode{129340, 129342, RNode{129328, 129337, RTip{}, RTip{}}, RNode{129399, 129399, RTip{}, RNode{129461, 129462, RTip{}, RTip{}}}}

def t50_2460() -> RT:
  RNode{129489, 129501, RNode{129467, 129467, RTip{}, RNode{129485, 129487, RTip{}, RTip{}}}, RNode{129731, 129733, RTip{}, RNode{129776, 129784, RTip{}, RTip{}}}}

def t50() -> RT:
  RNode{128405, 128406, RNode{128102, 128120, RNode{127938, 127940, t50_2453(), t50_2454()}, RNode{128145, 128145, t50_2455(), t50_2456()}}, RNode{129318, 129318, RNode{128704, 128704, t50_2457(), t50_2458()}, RNode{129464, 129465, t50_2459(), t50_2460()}}}

def up_50(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t50(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t50(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t50(), True{}, RTip{}, RTip{}}

# \p{Emoji_Component}: 10 ranges
def t51_2461() -> RT:
  RNode{8205, 8205, RTip{}, RTip{}}

def t51_2462() -> RT:
  RNode{127462, 127487, RTip{}, RTip{}}

def t51_2463() -> RT:
  RNode{917536, 917631, RTip{}, RTip{}}

def t51() -> RT:
  RNode{8419, 8419, RNode{42, 42, RNode{35, 35, RTip{}, RTip{}}, RNode{48, 57, RTip{}, t51_2461()}}, RNode{127995, 127999, RNode{65039, 65039, RTip{}, t51_2462()}, RNode{129456, 129459, RTip{}, t51_2463()}}}

def up_51(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t51(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t51(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t51(), True{}, RTip{}, RTip{}}

# \p{Regional_Indicator}: 1 ranges
def t52() -> RT:
  RNode{127462, 127487, RTip{}, RTip{}}

def up_52(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t52(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t52(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t52(), True{}, RTip{}, RTip{}}

# \p{ID_Start}: 677 ranges
def t53_2465() -> RT:
  RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RNode{181, 181, RTip{}, RTip{}}}}

def t53_2466() -> RT:
  RNode{216, 246, RNode{192, 214, RTip{}, RTip{}}, RNode{248, 705, RTip{}, RNode{710, 721, RTip{}, RTip{}}}}

def t53_2467() -> RT:
  RNode{750, 750, RNode{748, 748, RTip{}, RTip{}}, RNode{880, 884, RTip{}, RNode{886, 887, RTip{}, RTip{}}}}

def t53_2468() -> RT:
  RNode{904, 906, RNode{895, 895, RTip{}, RNode{902, 902, RTip{}, RTip{}}}, RNode{908, 908, RTip{}, RNode{910, 929, RTip{}, RTip{}}}}

def t53_2469() -> RT:
  RNode{1162, 1327, RNode{1015, 1153, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, RNode{1369, 1369, RTip{}, RTip{}}}}

def t53_2470() -> RT:
  RNode{1519, 1522, RNode{1488, 1514, RTip{}, RTip{}}, RNode{1568, 1610, RTip{}, RNode{1646, 1647, RTip{}, RTip{}}}}

def t53_2471() -> RT:
  RNode{1765, 1766, RNode{1749, 1749, RTip{}, RTip{}}, RNode{1774, 1775, RTip{}, RNode{1786, 1788, RTip{}, RTip{}}}}

def t53_2472() -> RT:
  RNode{1869, 1957, RNode{1808, 1808, RTip{}, RNode{1810, 1839, RTip{}, RTip{}}}, RNode{1969, 1969, RTip{}, RNode{1994, 2026, RTip{}, RTip{}}}}

def t53_2473() -> RT:
  RNode{2048, 2069, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2074, 2074, RTip{}, RNode{2084, 2084, RTip{}, RTip{}}}}

def t53_2474() -> RT:
  RNode{2144, 2154, RNode{2112, 2136, RTip{}, RTip{}}, RNode{2160, 2183, RTip{}, RNode{2185, 2190, RTip{}, RTip{}}}}

def t53_2475() -> RT:
  RNode{2365, 2365, RNode{2308, 2361, RTip{}, RTip{}}, RNode{2384, 2384, RTip{}, RNode{2392, 2401, RTip{}, RTip{}}}}

def t53_2476() -> RT:
  RNode{2451, 2472, RNode{2437, 2444, RTip{}, RNode{2447, 2448, RTip{}, RTip{}}}, RNode{2474, 2480, RTip{}, RNode{2482, 2482, RTip{}, RTip{}}}}

def t53_2477() -> RT:
  RNode{2510, 2510, RNode{2493, 2493, RTip{}, RTip{}}, RNode{2524, 2525, RTip{}, RNode{2527, 2529, RTip{}, RTip{}}}}

def t53_2478() -> RT:
  RNode{2565, 2570, RNode{2556, 2556, RTip{}, RTip{}}, RNode{2575, 2576, RTip{}, RNode{2579, 2600, RTip{}, RTip{}}}}

def t53_2479() -> RT:
  RNode{2613, 2614, RNode{2610, 2611, RTip{}, RTip{}}, RNode{2616, 2617, RTip{}, RNode{2649, 2652, RTip{}, RTip{}}}}

def t53_2480() -> RT:
  RNode{2703, 2705, RNode{2674, 2676, RTip{}, RNode{2693, 2701, RTip{}, RTip{}}}, RNode{2707, 2728, RTip{}, RNode{2730, 2736, RTip{}, RTip{}}}}

def t53_2464() -> RT:
  RNode{2036, 2037, RNode{931, 1013, RNode{736, 740, RNode{186, 186, t53_2465(), t53_2466()}, RNode{890, 893, t53_2467(), t53_2468()}}, RNode{1649, 1747, RNode{1376, 1416, t53_2469(), t53_2470()}, RNode{1791, 1791, t53_2471(), t53_2472()}}}, RNode{2486, 2489, RNode{2208, 2249, RNode{2088, 2088, t53_2473(), t53_2474()}, RNode{2417, 2432, t53_2475(), t53_2476()}}, RNode{2602, 2608, RNode{2544, 2545, t53_2477(), t53_2478()}, RNode{2654, 2654, t53_2479(), t53_2480()}}}}

def t53_2482() -> RT:
  RNode{2749, 2749, RNode{2741, 2745, RTip{}, RTip{}}, RNode{2768, 2768, RTip{}, RNode{2784, 2785, RTip{}, RTip{}}}}

def t53_2483() -> RT:
  RNode{2831, 2832, RNode{2821, 2828, RTip{}, RTip{}}, RNode{2835, 2856, RTip{}, RNode{2858, 2864, RTip{}, RTip{}}}}

def t53_2484() -> RT:
  RNode{2877, 2877, RNode{2869, 2873, RTip{}, RTip{}}, RNode{2908, 2909, RTip{}, RNode{2911, 2913, RTip{}, RTip{}}}}

def t53_2485() -> RT:
  RNode{2958, 2960, RNode{2947, 2947, RTip{}, RNode{2949, 2954, RTip{}, RTip{}}}, RNode{2962, 2965, RTip{}, RNode{2969, 2970, RTip{}, RTip{}}}}

def t53_2486() -> RT:
  RNode{2979, 2980, RNode{2974, 2975, RTip{}, RTip{}}, RNode{2984, 2986, RTip{}, RNode{2990, 3001, RTip{}, RTip{}}}}

def t53_2487() -> RT:
  RNode{3086, 3088, RNode{3077, 3084, RTip{}, RTip{}}, RNode{3090, 3112, RTip{}, RNode{3114, 3129, RTip{}, RTip{}}}}

def t53_2488() -> RT:
  RNode{3165, 3165, RNode{3160, 3162, RTip{}, RTip{}}, RNode{3168, 3169, RTip{}, RNode{3200, 3200, RTip{}, RTip{}}}}

def t53_2489() -> RT:
  RNode{3242, 3251, RNode{3214, 3216, RTip{}, RNode{3218, 3240, RTip{}, RTip{}}}, RNode{3253, 3257, RTip{}, RNode{3261, 3261, RTip{}, RTip{}}}}

def t53_2490() -> RT:
  RNode{3313, 3314, RNode{3296, 3297, RTip{}, RTip{}}, RNode{3332, 3340, RTip{}, RNode{3342, 3344, RTip{}, RTip{}}}}

def t53_2491() -> RT:
  RNode{3406, 3406, RNode{3389, 3389, RTip{}, RTip{}}, RNode{3412, 3414, RTip{}, RNode{3423, 3425, RTip{}, RTip{}}}}

def t53_2492() -> RT:
  RNode{3482, 3505, RNode{3461, 3478, RTip{}, RTip{}}, RNode{3507, 3515, RTip{}, RNode{3517, 3517, RTip{}, RTip{}}}}

def t53_2493() -> RT:
  RNode{3648, 3654, RNode{3585, 3632, RTip{}, RNode{3634, 3635, RTip{}, RTip{}}}, RNode{3713, 3714, RTip{}, RNode{3716, 3716, RTip{}, RTip{}}}}

def t53_2494() -> RT:
  RNode{3749, 3749, RNode{3724, 3747, RTip{}, RTip{}}, RNode{3751, 3760, RTip{}, RNode{3762, 3763, RTip{}, RTip{}}}}

def t53_2495() -> RT:
  RNode{3804, 3807, RNode{3776, 3780, RTip{}, RNode{3782, 3782, RTip{}, RTip{}}}, RNode{3840, 3840, RTip{}, RNode{3904, 3911, RTip{}, RTip{}}}}

def t53_2496() -> RT:
  RNode{4096, 4138, RNode{3976, 3980, RTip{}, RTip{}}, RNode{4159, 4159, RTip{}, RNode{4176, 4181, RTip{}, RTip{}}}}

def t53_2497() -> RT:
  RNode{4206, 4208, RNode{4193, 4193, RTip{}, RNode{4197, 4198, RTip{}, RTip{}}}, RNode{4213, 4225, RTip{}, RNode{4238, 4238, RTip{}, RTip{}}}}

def t53_2481() -> RT:
  RNode{3293, 3294, RNode{2972, 2972, RNode{2866, 2867, RNode{2809, 2809, t53_2482(), t53_2483()}, RNode{2929, 2929, t53_2484(), t53_2485()}}, RNode{3133, 3133, RNode{3024, 3024, t53_2486(), t53_2487()}, RNode{3205, 3212, t53_2488(), t53_2489()}}}, RNode{3718, 3722, RNode{3450, 3455, RNode{3346, 3386, t53_2490(), t53_2491()}, RNode{3520, 3526, t53_2492(), t53_2493()}}, RNode{3913, 3948, RNode{3773, 3773, t53_2494(), t53_2495()}, RNode{4186, 4189, t53_2496(), t53_2497()}}}}

def t53_2499() -> RT:
  RNode{4301, 4301, RNode{4295, 4295, RTip{}, RTip{}}, RNode{4304, 4346, RTip{}, RNode{4348, 4680, RTip{}, RTip{}}}}

def t53_2500() -> RT:
  RNode{4696, 4696, RNode{4688, 4694, RTip{}, RTip{}}, RNode{4698, 4701, RTip{}, RNode{4704, 4744, RTip{}, RTip{}}}}

def t53_2501() -> RT:
  RNode{4786, 4789, RNode{4752, 4784, RTip{}, RTip{}}, RNode{4792, 4798, RTip{}, RNode{4800, 4800, RTip{}, RTip{}}}}

def t53_2502() -> RT:
  RNode{4882, 4885, RNode{4808, 4822, RTip{}, RNode{4824, 4880, RTip{}, RTip{}}}, RNode{4888, 4954, RTip{}, RNode{4992, 5007, RTip{}, RTip{}}}}

def t53_2503() -> RT:
  RNode{5121, 5740, RNode{5112, 5117, RTip{}, RTip{}}, RNode{5743, 5759, RTip{}, RNode{5761, 5786, RTip{}, RTip{}}}}

def t53_2504() -> RT:
  RNode{5888, 5905, RNode{5870, 5880, RTip{}, RTip{}}, RNode{5919, 5937, RTip{}, RNode{5952, 5969, RTip{}, RTip{}}}}

def t53_2505() -> RT:
  RNode{6016, 6067, RNode{5998, 6000, RTip{}, RTip{}}, RNode{6103, 6103, RTip{}, RNode{6108, 6108, RTip{}, RTip{}}}}

def t53_2506() -> RT:
  RNode{6320, 6389, RNode{6272, 6312, RTip{}, RNode{6314, 6314, RTip{}, RTip{}}}, RNode{6400, 6430, RTip{}, RNode{6480, 6509, RTip{}, RTip{}}}}

def t53_2507() -> RT:
  RNode{6576, 6601, RNode{6528, 6571, RTip{}, RTip{}}, RNode{6656, 6678, RTip{}, RNode{6688, 6740, RTip{}, RTip{}}}}

def t53_2508() -> RT:
  RNode{6981, 6988, RNode{6917, 6963, RTip{}, RTip{}}, RNode{7043, 7072, RTip{}, RNode{7086, 7087, RTip{}, RTip{}}}}

def t53_2509() -> RT:
  RNode{7245, 7247, RNode{7168, 7203, RTip{}, RTip{}}, RNode{7258, 7293, RTip{}, RNode{7296, 7306, RTip{}, RTip{}}}}

def t53_2510() -> RT:
  RNode{7406, 7411, RNode{7357, 7359, RTip{}, RNode{7401, 7404, RTip{}, RTip{}}}, RNode{7413, 7414, RTip{}, RNode{7418, 7418, RTip{}, RTip{}}}}

def t53_2511() -> RT:
  RNode{7960, 7965, RNode{7680, 7957, RTip{}, RTip{}}, RNode{7968, 8005, RTip{}, RNode{8008, 8013, RTip{}, RTip{}}}}

def t53_2512() -> RT:
  RNode{8029, 8029, RNode{8025, 8025, RTip{}, RNode{8027, 8027, RTip{}, RTip{}}}, RNode{8031, 8061, RTip{}, RNode{8064, 8116, RTip{}, RTip{}}}}

def t53_2513() -> RT:
  RNode{8130, 8132, RNode{8126, 8126, RTip{}, RTip{}}, RNode{8134, 8140, RTip{}, RNode{8144, 8147, RTip{}, RTip{}}}}

def t53_2514() -> RT:
  RNode{8182, 8188, RNode{8160, 8172, RTip{}, RNode{8178, 8180, RTip{}, RTip{}}}, RNode{8305, 8305, RTip{}, RNode{8319, 8319, RTip{}, RTip{}}}}

def t53_2498() -> RT:
  RNode{6512, 6516, RNode{5024, 5109, RNode{4746, 4749, RNode{4682, 4685, t53_2499(), t53_2500()}, RNode{4802, 4805, t53_2501(), t53_2502()}}, RNode{5984, 5996, RNode{5792, 5866, t53_2503(), t53_2504()}, RNode{6176, 6264, t53_2505(), t53_2506()}}}, RNode{7424, 7615, RNode{7098, 7141, RNode{6823, 6823, t53_2507(), t53_2508()}, RNode{7312, 7354, t53_2509(), t53_2510()}}, RNode{8118, 8124, RNode{8016, 8023, t53_2511(), t53_2512()}, RNode{8150, 8155, t53_2513(), t53_2514()}}}}

def t53_2516() -> RT:
  RNode{8455, 8455, RNode{8450, 8450, RTip{}, RTip{}}, RNode{8458, 8467, RTip{}, RNode{8469, 8469, RTip{}, RTip{}}}}

def t53_2517() -> RT:
  RNode{8486, 8486, RNode{8484, 8484, RTip{}, RTip{}}, RNode{8488, 8488, RTip{}, RNode{8490, 8505, RTip{}, RTip{}}}}

def t53_2518() -> RT:
  RNode{8526, 8526, RNode{8517, 8521, RTip{}, RTip{}}, RNode{8544, 8584, RTip{}, RNode{11264, 11492, RTip{}, RTip{}}}}

def t53_2519() -> RT:
  RNode{11559, 11559, RNode{11506, 11507, RTip{}, RNode{11520, 11557, RTip{}, RTip{}}}, RNode{11565, 11565, RTip{}, RNode{11568, 11623, RTip{}, RTip{}}}}

def t53_2520() -> RT:
  RNode{11680, 11686, RNode{11648, 11670, RTip{}, RTip{}}, RNode{11688, 11694, RTip{}, RNode{11696, 11702, RTip{}, RTip{}}}}

def t53_2521() -> RT:
  RNode{11720, 11726, RNode{11712, 11718, RTip{}, RTip{}}, RNode{11728, 11734, RTip{}, RNode{11736, 11742, RTip{}, RTip{}}}}

def t53_2522() -> RT:
  RNode{12337, 12341, RNode{12321, 12329, RTip{}, RTip{}}, RNode{12344, 12348, RTip{}, RNode{12353, 12438, RTip{}, RTip{}}}}

def t53_2523() -> RT:
  RNode{12549, 12591, RNode{12449, 12538, RTip{}, RNode{12540, 12543, RTip{}, RTip{}}}, RNode{12593, 12686, RTip{}, RNode{12704, 12735, RTip{}, RTip{}}}}

def t53_2524() -> RT:
  RNode{19968, 42124, RNode{13312, 19903, RTip{}, RTip{}}, RNode{42192, 42237, RTip{}, RNode{42240, 42508, RTip{}, RTip{}}}}

def t53_2525() -> RT:
  RNode{42560, 42606, RNode{42538, 42539, RTip{}, RTip{}}, RNode{42623, 42653, RTip{}, RNode{42656, 42735, RTip{}, RTip{}}}}

def t53_2526() -> RT:
  RNode{42891, 42957, RNode{42786, 42888, RTip{}, RTip{}}, RNode{42960, 42961, RTip{}, RNode{42963, 42963, RTip{}, RTip{}}}}

def t53_2527() -> RT:
  RNode{43015, 43018, RNode{42994, 43009, RTip{}, RNode{43011, 43013, RTip{}, RTip{}}}, RNode{43020, 43042, RTip{}, RNode{43072, 43123, RTip{}, RTip{}}}}

def t53_2528() -> RT:
  RNode{43259, 43259, RNode{43250, 43255, RTip{}, RTip{}}, RNode{43261, 43262, RTip{}, RNode{43274, 43301, RTip{}, RTip{}}}}

def t53_2529() -> RT:
  RNode{43471, 43471, RNode{43360, 43388, RTip{}, RNode{43396, 43442, RTip{}, RTip{}}}, RNode{43488, 43492, RTip{}, RNode{43494, 43503, RTip{}, RTip{}}}}

def t53_2530() -> RT:
  RNode{43584, 43586, RNode{43520, 43560, RTip{}, RTip{}}, RNode{43588, 43595, RTip{}, RNode{43616, 43638, RTip{}, RTip{}}}}

def t53_2531() -> RT:
  RNode{43701, 43702, RNode{43646, 43695, RTip{}, RNode{43697, 43697, RTip{}, RTip{}}}, RNode{43705, 43709, RTip{}, RNode{43712, 43712, RTip{}, RTip{}}}}

def t53_2515() -> RT:
  RNode{12784, 12799, RNode{11631, 11631, RNode{8508, 8511, RNode{8472, 8477, t53_2516(), t53_2517()}, RNode{11499, 11502, t53_2518(), t53_2519()}}, RNode{12293, 12295, RNode{11704, 11710, t53_2520(), t53_2521()}, RNode{12443, 12447, t53_2522(), t53_2523()}}}, RNode{43138, 43187, RNode{42775, 42783, RNode{42512, 42527, t53_2524(), t53_2525()}, RNode{42965, 42972, t53_2526(), t53_2527()}}, RNode{43514, 43518, RNode{43312, 43334, t53_2528(), t53_2529()}, RNode{43642, 43642, t53_2530(), t53_2531()}}}}

def t53_2533() -> RT:
  RNode{43744, 43754, RNode{43739, 43741, RTip{}, RTip{}}, RNode{43762, 43764, RTip{}, RNode{43777, 43782, RTip{}, RTip{}}}}

def t53_2534() -> RT:
  RNode{43808, 43814, RNode{43793, 43798, RTip{}, RTip{}}, RNode{43816, 43822, RTip{}, RNode{43824, 43866, RTip{}, RTip{}}}}

def t53_2535() -> RT:
  RNode{44032, 55203, RNode{43888, 44002, RTip{}, RTip{}}, RNode{55216, 55238, RTip{}, RNode{55243, 55291, RTip{}, RTip{}}}}

def t53_2536() -> RT:
  RNode{64275, 64279, RNode{64112, 64217, RTip{}, RNode{64256, 64262, RTip{}, RTip{}}}, RNode{64285, 64285, RTip{}, RNode{64287, 64296, RTip{}, RTip{}}}}

def t53_2537() -> RT:
  RNode{64318, 64318, RNode{64312, 64316, RTip{}, RTip{}}, RNode{64320, 64321, RTip{}, RNode{64323, 64324, RTip{}, RTip{}}}}

def t53_2538() -> RT:
  RNode{64848, 64911, RNode{64467, 64829, RTip{}, RTip{}}, RNode{64914, 64967, RTip{}, RNode{65008, 65019, RTip{}, RTip{}}}}

def t53_2539() -> RT:
  RNode{65313, 65338, RNode{65142, 65276, RTip{}, RTip{}}, RNode{65345, 65370, RTip{}, RNode{65382, 65470, RTip{}, RTip{}}}}

def t53_2540() -> RT:
  RNode{65498, 65500, RNode{65482, 65487, RTip{}, RNode{65490, 65495, RTip{}, RTip{}}}, RNode{65536, 65547, RTip{}, RNode{65549, 65574, RTip{}, RTip{}}}}

def t53_2541() -> RT:
  RNode{65599, 65613, RNode{65596, 65597, RTip{}, RTip{}}, RNode{65616, 65629, RTip{}, RNode{65664, 65786, RTip{}, RTip{}}}}

def t53_2542() -> RT:
  RNode{66208, 66256, RNode{66176, 66204, RTip{}, RTip{}}, RNode{66304, 66335, RTip{}, RNode{66349, 66378, RTip{}, RTip{}}}}

def t53_2543() -> RT:
  RNode{66464, 66499, RNode{66432, 66461, RTip{}, RTip{}}, RNode{66504, 66511, RTip{}, RNode{66513, 66517, RTip{}, RTip{}}}}

def t53_2544() -> RT:
  RNode{66816, 66855, RNode{66736, 66771, RTip{}, RNode{66776, 66811, RTip{}, RTip{}}}, RNode{66864, 66915, RTip{}, RNode{66928, 66938, RTip{}, RTip{}}}}

def t53_2545() -> RT:
  RNode{66964, 66965, RNode{66956, 66962, RTip{}, RTip{}}, RNode{66967, 66977, RTip{}, RNode{66979, 66993, RTip{}, RTip{}}}}

def t53_2546() -> RT:
  RNode{67008, 67059, RNode{67003, 67004, RTip{}, RTip{}}, RNode{67072, 67382, RTip{}, RNode{67392, 67413, RTip{}, RTip{}}}}

def t53_2547() -> RT:
  RNode{67463, 67504, RNode{67456, 67461, RTip{}, RTip{}}, RNode{67506, 67514, RTip{}, RNode{67584, 67589, RTip{}, RTip{}}}}

def t53_2548() -> RT:
  RNode{67644, 67644, RNode{67594, 67637, RTip{}, RNode{67639, 67640, RTip{}, RTip{}}}, RNode{67647, 67669, RTip{}, RNode{67680, 67702, RTip{}, RTip{}}}}

def t53_2532() -> RT:
  RNode{65576, 65594, RNode{64298, 64310, RNode{43868, 43881, RNode{43785, 43790, t53_2533(), t53_2534()}, RNode{63744, 64109, t53_2535(), t53_2536()}}, RNode{65136, 65140, RNode{64326, 64433, t53_2537(), t53_2538()}, RNode{65474, 65479, t53_2539(), t53_2540()}}}, RNode{66940, 66954, RNode{66384, 66421, RNode{65856, 65908, t53_2541(), t53_2542()}, RNode{66560, 66717, t53_2543(), t53_2544()}}, RNode{67424, 67431, RNode{66995, 67001, t53_2545(), t53_2546()}, RNode{67592, 67592, t53_2547(), t53_2548()}}}}

def t53_2550() -> RT:
  RNode{67828, 67829, RNode{67808, 67826, RTip{}, RTip{}}, RNode{67840, 67861, RTip{}, RNode{67872, 67897, RTip{}, RTip{}}}}

def t53_2551() -> RT:
  RNode{68096, 68096, RNode{68030, 68031, RTip{}, RTip{}}, RNode{68112, 68115, RTip{}, RNode{68117, 68119, RTip{}, RTip{}}}}

def t53_2552() -> RT:
  RNode{68224, 68252, RNode{68192, 68220, RTip{}, RTip{}}, RNode{68288, 68295, RTip{}, RNode{68297, 68324, RTip{}, RTip{}}}}

def t53_2553() -> RT:
  RNode{68480, 68497, RNode{68416, 68437, RTip{}, RNode{68448, 68466, RTip{}, RTip{}}}, RNode{68608, 68680, RTip{}, RNode{68736, 68786, RTip{}, RTip{}}}}

def t53_2554() -> RT:
  RNode{68938, 68965, RNode{68864, 68899, RTip{}, RTip{}}, RNode{68975, 68997, RTip{}, RNode{69248, 69289, RTip{}, RTip{}}}}

def t53_2555() -> RT:
  RNode{69376, 69404, RNode{69314, 69316, RTip{}, RTip{}}, RNode{69415, 69415, RTip{}, RNode{69424, 69445, RTip{}, RTip{}}}}

def t53_2556() -> RT:
  RNode{69600, 69622, RNode{69552, 69572, RTip{}, RTip{}}, RNode{69635, 69687, RTip{}, RNode{69745, 69746, RTip{}, RTip{}}}}

def t53_2557() -> RT:
  RNode{69891, 69926, RNode{69763, 69807, RTip{}, RNode{69840, 69864, RTip{}, RTip{}}}, RNode{69956, 69956, RTip{}, RNode{69959, 69959, RTip{}, RTip{}}}}

def t53_2558() -> RT:
  RNode{70019, 70066, RNode{70006, 70006, RTip{}, RTip{}}, RNode{70081, 70084, RTip{}, RNode{70106, 70106, RTip{}, RTip{}}}}

def t53_2559() -> RT:
  RNode{70163, 70187, RNode{70144, 70161, RTip{}, RTip{}}, RNode{70207, 70208, RTip{}, RNode{70272, 70278, RTip{}, RTip{}}}}

def t53_2560() -> RT:
  RNode{70287, 70301, RNode{70282, 70285, RTip{}, RTip{}}, RNode{70303, 70312, RTip{}, RNode{70320, 70366, RTip{}, RTip{}}}}

def t53_2561() -> RT:
  RNode{70442, 70448, RNode{70415, 70416, RTip{}, RNode{70419, 70440, RTip{}, RTip{}}}, RNode{70450, 70451, RTip{}, RNode{70453, 70457, RTip{}, RTip{}}}}

def t53_2562() -> RT:
  RNode{70493, 70497, RNode{70480, 70480, RTip{}, RTip{}}, RNode{70528, 70537, RTip{}, RNode{70539, 70539, RTip{}, RTip{}}}}

def t53_2563() -> RT:
  RNode{70609, 70609, RNode{70544, 70581, RTip{}, RNode{70583, 70583, RTip{}, RTip{}}}, RNode{70611, 70611, RTip{}, RNode{70656, 70708, RTip{}, RTip{}}}}

def t53_2564() -> RT:
  RNode{70784, 70831, RNode{70751, 70753, RTip{}, RTip{}}, RNode{70852, 70853, RTip{}, RNode{70855, 70855, RTip{}, RTip{}}}}

def t53_2565() -> RT:
  RNode{71236, 71236, RNode{71128, 71131, RTip{}, RNode{71168, 71215, RTip{}, RTip{}}}, RNode{71296, 71338, RTip{}, RNode{71352, 71352, RTip{}, RTip{}}}}

def t53_2549() -> RT:
  RNode{69968, 70002, RNode{68800, 68850, RNode{68121, 68149, RNode{67968, 68023, t53_2550(), t53_2551()}, RNode{68352, 68405, t53_2552(), t53_2553()}}, RNode{69488, 69505, RNode{69296, 69297, t53_2554(), t53_2555()}, RNode{69749, 69749, t53_2556(), t53_2557()}}}, RNode{70461, 70461, RNode{70280, 70280, RNode{70108, 70108, t53_2558(), t53_2559()}, RNode{70405, 70412, t53_2560(), t53_2561()}}, RNode{70727, 70730, RNode{70542, 70542, t53_2562(), t53_2563()}, RNode{71040, 71086, t53_2564(), t53_2565()}}}}

def t53_2567() -> RT:
  RNode{71680, 71723, RNode{71488, 71494, RTip{}, RTip{}}, RNode{71840, 71903, RTip{}, RNode{71935, 71942, RTip{}, RTip{}}}}

def t53_2568() -> RT:
  RNode{71957, 71958, RNode{71948, 71955, RTip{}, RTip{}}, RNode{71960, 71983, RTip{}, RNode{71999, 71999, RTip{}, RTip{}}}}

def t53_2569() -> RT:
  RNode{72106, 72144, RNode{72096, 72103, RTip{}, RTip{}}, RNode{72161, 72161, RTip{}, RNode{72163, 72163, RTip{}, RTip{}}}}

def t53_2570() -> RT:
  RNode{72272, 72272, RNode{72203, 72242, RTip{}, RNode{72250, 72250, RTip{}, RTip{}}}, RNode{72284, 72329, RTip{}, RNode{72349, 72349, RTip{}, RTip{}}}}

def t53_2571() -> RT:
  RNode{72704, 72712, RNode{72640, 72672, RTip{}, RTip{}}, RNode{72714, 72750, RTip{}, RNode{72768, 72768, RTip{}, RTip{}}}}

def t53_2572() -> RT:
  RNode{72968, 72969, RNode{72960, 72966, RTip{}, RTip{}}, RNode{72971, 73008, RTip{}, RNode{73030, 73030, RTip{}, RTip{}}}}

def t53_2573() -> RT:
  RNode{73066, 73097, RNode{73063, 73064, RTip{}, RTip{}}, RNode{73112, 73112, RTip{}, RNode{73440, 73458, RTip{}, RTip{}}}}

def t53_2574() -> RT:
  RNode{73648, 73648, RNode{73476, 73488, RTip{}, RNode{73490, 73523, RTip{}, RTip{}}}, RNode{73728, 74649, RTip{}, RNode{74752, 74862, RTip{}, RTip{}}}}

def t53_2575() -> RT:
  RNode{77824, 78895, RNode{77712, 77808, RTip{}, RTip{}}, RNode{78913, 78918, RTip{}, RNode{78944, 82938, RTip{}, RTip{}}}}

def t53_2576() -> RT:
  RNode{92160, 92728, RNode{90368, 90397, RTip{}, RTip{}}, RNode{92736, 92766, RTip{}, RNode{92784, 92862, RTip{}, RTip{}}}}

def t53_2577() -> RT:
  RNode{92992, 92995, RNode{92928, 92975, RTip{}, RTip{}}, RNode{93027, 93047, RTip{}, RNode{93053, 93071, RTip{}, RTip{}}}}

def t53_2578() -> RT:
  RNode{94032, 94032, RNode{93760, 93823, RTip{}, RNode{93952, 94026, RTip{}, RTip{}}}, RNode{94099, 94111, RTip{}, RNode{94176, 94177, RTip{}, RTip{}}}}

def t53_2579() -> RT:
  RNode{100352, 101589, RNode{94208, 100343, RTip{}, RTip{}}, RNode{101631, 101640, RTip{}, RNode{110576, 110579, RTip{}, RTip{}}}}

def t53_2580() -> RT:
  RNode{110898, 110898, RNode{110589, 110590, RTip{}, RNode{110592, 110882, RTip{}, RTip{}}}, RNode{110928, 110930, RTip{}, RNode{110933, 110933, RTip{}, RTip{}}}}

def t53_2581() -> RT:
  RNode{113664, 113770, RNode{110960, 111355, RTip{}, RTip{}}, RNode{113776, 113788, RTip{}, RNode{113792, 113800, RTip{}, RTip{}}}}

def t53_2582() -> RT:
  RNode{119966, 119967, RNode{119808, 119892, RTip{}, RNode{119894, 119964, RTip{}, RTip{}}}, RNode{119970, 119970, RTip{}, RNode{119973, 119974, RTip{}, RTip{}}}}

def t53_2566() -> RT:
  RNode{74880, 75075, RNode{72368, 72440, RNode{72001, 72001, RNode{71945, 71945, t53_2567(), t53_2568()}, RNode{72192, 72192, t53_2569(), t53_2570()}}, RNode{73056, 73061, RNode{72818, 72847, t53_2571(), t53_2572()}, RNode{73474, 73474, t53_2573(), t53_2574()}}}, RNode{94179, 94179, RNode{92880, 92909, RNode{82944, 83526, t53_2575(), t53_2576()}, RNode{93504, 93548, t53_2577(), t53_2578()}}, RNode{110948, 110951, RNode{110581, 110587, t53_2579(), t53_2580()}, RNode{113808, 113817, t53_2581(), t53_2582()}}}}

def t53_2584() -> RT:
  RNode{119995, 119995, RNode{119982, 119993, RTip{}, RTip{}}, RNode{119997, 120003, RTip{}, RNode{120005, 120069, RTip{}, RTip{}}}}

def t53_2585() -> RT:
  RNode{120086, 120092, RNode{120077, 120084, RTip{}, RTip{}}, RNode{120094, 120121, RTip{}, RNode{120123, 120126, RTip{}, RTip{}}}}

def t53_2586() -> RT:
  RNode{120138, 120144, RNode{120134, 120134, RTip{}, RTip{}}, RNode{120146, 120485, RTip{}, RNode{120488, 120512, RTip{}, RTip{}}}}

def t53_2587() -> RT:
  RNode{120598, 120628, RNode{120540, 120570, RTip{}, RNode{120572, 120596, RTip{}, RTip{}}}, RNode{120630, 120654, RTip{}, RNode{120656, 120686, RTip{}, RTip{}}}}

def t53_2588() -> RT:
  RNode{120746, 120770, RNode{120714, 120744, RTip{}, RTip{}}, RNode{120772, 120779, RTip{}, RNode{122624, 122654, RTip{}, RTip{}}}}

def t53_2589() -> RT:
  RNode{123136, 123180, RNode{122928, 122989, RTip{}, RTip{}}, RNode{123191, 123197, RTip{}, RNode{123214, 123214, RTip{}, RTip{}}}}

def t53_2590() -> RT:
  RNode{124112, 124139, RNode{123584, 123627, RTip{}, RTip{}}, RNode{124368, 124397, RTip{}, RNode{124400, 124400, RTip{}, RTip{}}}}

def t53_2591() -> RT:
  RNode{124912, 124926, RNode{124904, 124907, RTip{}, RNode{124909, 124910, RTip{}, RTip{}}}, RNode{124928, 125124, RTip{}, RNode{125184, 125251, RTip{}, RTip{}}}}

def t53_2592() -> RT:
  RNode{126469, 126495, RNode{126464, 126467, RTip{}, RTip{}}, RNode{126497, 126498, RTip{}, RNode{126500, 126500, RTip{}, RTip{}}}}

def t53_2593() -> RT:
  RNode{126516, 126519, RNode{126505, 126514, RTip{}, RTip{}}, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}}

def t53_2594() -> RT:
  RNode{126537, 126537, RNode{126535, 126535, RTip{}, RTip{}}, RNode{126539, 126539, RTip{}, RNode{126541, 126543, RTip{}, RTip{}}}}

def t53_2595() -> RT:
  RNode{126553, 126553, RNode{126548, 126548, RTip{}, RNode{126551, 126551, RTip{}, RTip{}}}, RNode{126555, 126555, RTip{}, RNode{126557, 126557, RTip{}, RTip{}}}}

def t53_2596() -> RT:
  RNode{126564, 126564, RNode{126561, 126562, RTip{}, RTip{}}, RNode{126567, 126570, RTip{}, RNode{126572, 126578, RTip{}, RTip{}}}}

def t53_2597() -> RT:
  RNode{126592, 126601, RNode{126585, 126588, RTip{}, RNode{126590, 126590, RTip{}, RTip{}}}, RNode{126603, 126619, RTip{}, RNode{126625, 126627, RTip{}, RTip{}}}}

def t53_2598() -> RT:
  RNode{131072, 173791, RNode{126635, 126651, RTip{}, RTip{}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t53_2599() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}}

def t53_2583() -> RT:
  RNode{125259, 125259, RNode{120688, 120712, RNode{120128, 120132, RNode{120071, 120074, t53_2584(), t53_2585()}, RNode{120514, 120538, t53_2586(), t53_2587()}}, RNode{123536, 123565, RNode{122661, 122666, t53_2588(), t53_2589()}, RNode{124896, 124902, t53_2590(), t53_2591()}}}, RNode{126559, 126559, RNode{126530, 126530, RNode{126503, 126503, t53_2592(), t53_2593()}, RNode{126545, 126546, t53_2594(), t53_2595()}}, RNode{126629, 126633, RNode{126580, 126583, t53_2596(), t53_2597()}, RNode{178208, 183969, t53_2598(), t53_2599()}}}}

def t53() -> RT:
  RNode{43714, 43714, RNode{4256, 4293, RNode{2738, 2739, t53_2464(), t53_2481()}, RNode{8336, 8348, t53_2498(), t53_2515()}}, RNode{71424, 71450, RNode{67712, 67742, t53_2532(), t53_2549()}, RNode{119977, 119980, t53_2566(), t53_2583()}}}

def t53ia() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def t53na() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def up_53(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t53(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t53(), False{}, t53ia(), RTip{}}
        case True{}:
          UP{t53(), True{}, t53na(), RTip{}}

# \p{ID_Continue}: 793 ranges
def t54_2601() -> RT:
  RNode{95, 95, RNode{48, 57, RTip{}, RNode{65, 90, RTip{}, RTip{}}}, RNode{97, 122, RTip{}, RNode{170, 170, RTip{}, RTip{}}}}

def t54_2602() -> RT:
  RNode{192, 214, RNode{183, 183, RTip{}, RNode{186, 186, RTip{}, RTip{}}}, RNode{216, 246, RTip{}, RNode{248, 705, RTip{}, RTip{}}}}

def t54_2603() -> RT:
  RNode{750, 750, RNode{736, 740, RTip{}, RNode{748, 748, RTip{}, RTip{}}}, RNode{768, 884, RTip{}, RNode{886, 887, RTip{}, RTip{}}}}

def t54_2604() -> RT:
  RNode{908, 908, RNode{895, 895, RTip{}, RNode{902, 906, RTip{}, RTip{}}}, RNode{910, 929, RTip{}, RNode{931, 1013, RTip{}, RTip{}}}}

def t54_2605() -> RT:
  RNode{1329, 1366, RNode{1155, 1159, RTip{}, RNode{1162, 1327, RTip{}, RTip{}}}, RNode{1369, 1369, RTip{}, RNode{1376, 1416, RTip{}, RTip{}}}}

def t54_2606() -> RT:
  RNode{1476, 1477, RNode{1471, 1471, RTip{}, RNode{1473, 1474, RTip{}, RTip{}}}, RNode{1479, 1479, RTip{}, RNode{1488, 1514, RTip{}, RTip{}}}}

def t54_2607() -> RT:
  RNode{1646, 1747, RNode{1552, 1562, RTip{}, RNode{1568, 1641, RTip{}, RTip{}}}, RNode{1749, 1756, RTip{}, RNode{1759, 1768, RTip{}, RTip{}}}}

def t54_2608() -> RT:
  RNode{1869, 1969, RNode{1791, 1791, RTip{}, RNode{1808, 1866, RTip{}, RTip{}}}, RNode{2042, 2042, RNode{1984, 2037, RTip{}, RTip{}}, RNode{2045, 2045, RTip{}, RTip{}}}}

def t54_2609() -> RT:
  RNode{2160, 2183, RNode{2112, 2139, RTip{}, RNode{2144, 2154, RTip{}, RTip{}}}, RNode{2185, 2190, RTip{}, RNode{2199, 2273, RTip{}, RTip{}}}}

def t54_2610() -> RT:
  RNode{2437, 2444, RNode{2406, 2415, RTip{}, RNode{2417, 2435, RTip{}, RTip{}}}, RNode{2447, 2448, RTip{}, RNode{2451, 2472, RTip{}, RTip{}}}}

def t54_2611() -> RT:
  RNode{2492, 2500, RNode{2482, 2482, RTip{}, RNode{2486, 2489, RTip{}, RTip{}}}, RNode{2503, 2504, RTip{}, RNode{2507, 2510, RTip{}, RTip{}}}}

def t54_2612() -> RT:
  RNode{2534, 2545, RNode{2524, 2525, RTip{}, RNode{2527, 2531, RTip{}, RTip{}}}, RNode{2558, 2558, RNode{2556, 2556, RTip{}, RTip{}}, RNode{2561, 2563, RTip{}, RTip{}}}}

def t54_2613() -> RT:
  RNode{2602, 2608, RNode{2575, 2576, RTip{}, RNode{2579, 2600, RTip{}, RTip{}}}, RNode{2610, 2611, RTip{}, RNode{2613, 2614, RTip{}, RTip{}}}}

def t54_2614() -> RT:
  RNode{2631, 2632, RNode{2620, 2620, RTip{}, RNode{2622, 2626, RTip{}, RTip{}}}, RNode{2635, 2637, RTip{}, RNode{2641, 2641, RTip{}, RTip{}}}}

def t54_2615() -> RT:
  RNode{2689, 2691, RNode{2654, 2654, RTip{}, RNode{2662, 2677, RTip{}, RTip{}}}, RNode{2693, 2701, RTip{}, RNode{2703, 2705, RTip{}, RTip{}}}}

def t54_2616() -> RT:
  RNode{2741, 2745, RNode{2730, 2736, RTip{}, RNode{2738, 2739, RTip{}, RTip{}}}, RNode{2759, 2761, RNode{2748, 2757, RTip{}, RTip{}}, RNode{2763, 2765, RTip{}, RTip{}}}}

def t54_2600() -> RT:
  RNode{2048, 2093, RNode{1015, 1153, RNode{710, 721, RNode{181, 181, t54_2601(), t54_2602()}, RNode{890, 893, t54_2603(), t54_2604()}}, RNode{1519, 1522, RNode{1425, 1469, t54_2605(), t54_2606()}, RNode{1770, 1788, t54_2607(), t54_2608()}}}, RNode{2565, 2570, RNode{2474, 2480, RNode{2275, 2403, t54_2609(), t54_2610()}, RNode{2519, 2519, t54_2611(), t54_2612()}}, RNode{2649, 2652, RNode{2616, 2617, t54_2613(), t54_2614()}, RNode{2707, 2728, t54_2615(), t54_2616()}}}}

def t54_2618() -> RT:
  RNode{2809, 2815, RNode{2784, 2787, RTip{}, RNode{2790, 2799, RTip{}, RTip{}}}, RNode{2817, 2819, RTip{}, RNode{2821, 2828, RTip{}, RTip{}}}}

def t54_2619() -> RT:
  RNode{2866, 2867, RNode{2835, 2856, RTip{}, RNode{2858, 2864, RTip{}, RTip{}}}, RNode{2869, 2873, RTip{}, RNode{2876, 2884, RTip{}, RTip{}}}}

def t54_2620() -> RT:
  RNode{2908, 2909, RNode{2891, 2893, RTip{}, RNode{2901, 2903, RTip{}, RTip{}}}, RNode{2911, 2915, RTip{}, RNode{2918, 2927, RTip{}, RTip{}}}}

def t54_2621() -> RT:
  RNode{2958, 2960, RNode{2946, 2947, RTip{}, RNode{2949, 2954, RTip{}, RTip{}}}, RNode{2962, 2965, RTip{}, RNode{2969, 2970, RTip{}, RTip{}}}}

def t54_2622() -> RT:
  RNode{2984, 2986, RNode{2974, 2975, RTip{}, RNode{2979, 2980, RTip{}, RTip{}}}, RNode{2990, 3001, RTip{}, RNode{3006, 3010, RTip{}, RTip{}}}}

def t54_2623() -> RT:
  RNode{3031, 3031, RNode{3018, 3021, RTip{}, RNode{3024, 3024, RTip{}, RTip{}}}, RNode{3046, 3055, RTip{}, RNode{3072, 3084, RTip{}, RTip{}}}}

def t54_2624() -> RT:
  RNode{3132, 3140, RNode{3090, 3112, RTip{}, RNode{3114, 3129, RTip{}, RTip{}}}, RNode{3142, 3144, RTip{}, RNode{3146, 3149, RTip{}, RTip{}}}}

def t54_2625() -> RT:
  RNode{3168, 3171, RNode{3160, 3162, RTip{}, RNode{3165, 3165, RTip{}, RTip{}}}, RNode{3200, 3203, RNode{3174, 3183, RTip{}, RTip{}}, RNode{3205, 3212, RTip{}, RTip{}}}}

def t54_2626() -> RT:
  RNode{3253, 3257, RNode{3218, 3240, RTip{}, RNode{3242, 3251, RTip{}, RTip{}}}, RNode{3260, 3268, RTip{}, RNode{3270, 3272, RTip{}, RTip{}}}}

def t54_2627() -> RT:
  RNode{3296, 3299, RNode{3285, 3286, RTip{}, RNode{3293, 3294, RTip{}, RTip{}}}, RNode{3302, 3311, RTip{}, RNode{3313, 3315, RTip{}, RTip{}}}}

def t54_2628() -> RT:
  RNode{3398, 3400, RNode{3342, 3344, RTip{}, RNode{3346, 3396, RTip{}, RTip{}}}, RNode{3402, 3406, RTip{}, RNode{3412, 3415, RTip{}, RTip{}}}}

def t54_2629() -> RT:
  RNode{3457, 3459, RNode{3430, 3439, RTip{}, RNode{3450, 3455, RTip{}, RTip{}}}, RNode{3482, 3505, RNode{3461, 3478, RTip{}, RTip{}}, RNode{3507, 3515, RTip{}, RTip{}}}}

def t54_2630() -> RT:
  RNode{3535, 3540, RNode{3520, 3526, RTip{}, RNode{3530, 3530, RTip{}, RTip{}}}, RNode{3542, 3542, RTip{}, RNode{3544, 3551, RTip{}, RTip{}}}}

def t54_2631() -> RT:
  RNode{3648, 3662, RNode{3570, 3571, RTip{}, RNode{3585, 3642, RTip{}, RTip{}}}, RNode{3664, 3673, RTip{}, RNode{3713, 3714, RTip{}, RTip{}}}}

def t54_2632() -> RT:
  RNode{3749, 3749, RNode{3718, 3722, RTip{}, RNode{3724, 3747, RTip{}, RTip{}}}, RNode{3751, 3773, RTip{}, RNode{3776, 3780, RTip{}, RTip{}}}}

def t54_2633() -> RT:
  RNode{3804, 3807, RNode{3784, 3790, RTip{}, RNode{3792, 3801, RTip{}, RTip{}}}, RNode{3864, 3865, RNode{3840, 3840, RTip{}, RTip{}}, RNode{3872, 3881, RTip{}, RTip{}}}}

def t54_2617() -> RT:
  RNode{3214, 3216, RNode{2972, 2972, RNode{2887, 2888, RNode{2831, 2832, t54_2618(), t54_2619()}, RNode{2929, 2929, t54_2620(), t54_2621()}}, RNode{3086, 3088, RNode{3014, 3016, t54_2622(), t54_2623()}, RNode{3157, 3158, t54_2624(), t54_2625()}}}, RNode{3517, 3517, RNode{3328, 3340, RNode{3274, 3277, t54_2626(), t54_2627()}, RNode{3423, 3427, t54_2628(), t54_2629()}}, RNode{3716, 3716, RNode{3558, 3567, t54_2630(), t54_2631()}, RNode{3782, 3782, t54_2632(), t54_2633()}}}}

def t54_2635() -> RT:
  RNode{3902, 3911, RNode{3895, 3895, RTip{}, RNode{3897, 3897, RTip{}, RTip{}}}, RNode{3913, 3948, RTip{}, RNode{3953, 3972, RTip{}, RTip{}}}}

def t54_2636() -> RT:
  RNode{4096, 4169, RNode{3993, 4028, RTip{}, RNode{4038, 4038, RTip{}, RTip{}}}, RNode{4176, 4253, RTip{}, RNode{4256, 4293, RTip{}, RTip{}}}}

def t54_2637() -> RT:
  RNode{4348, 4680, RNode{4301, 4301, RTip{}, RNode{4304, 4346, RTip{}, RTip{}}}, RNode{4682, 4685, RTip{}, RNode{4688, 4694, RTip{}, RTip{}}}}

def t54_2638() -> RT:
  RNode{4746, 4749, RNode{4698, 4701, RTip{}, RNode{4704, 4744, RTip{}, RTip{}}}, RNode{4752, 4784, RTip{}, RNode{4786, 4789, RTip{}, RTip{}}}}

def t54_2639() -> RT:
  RNode{4808, 4822, RNode{4800, 4800, RTip{}, RNode{4802, 4805, RTip{}, RTip{}}}, RNode{4824, 4880, RTip{}, RNode{4882, 4885, RTip{}, RTip{}}}}

def t54_2640() -> RT:
  RNode{4992, 5007, RNode{4957, 4959, RTip{}, RNode{4969, 4977, RTip{}, RTip{}}}, RNode{5024, 5109, RTip{}, RNode{5112, 5117, RTip{}, RTip{}}}}

def t54_2641() -> RT:
  RNode{5792, 5866, RNode{5743, 5759, RTip{}, RNode{5761, 5786, RTip{}, RTip{}}}, RNode{5870, 5880, RTip{}, RNode{5888, 5909, RTip{}, RTip{}}}}

def t54_2642() -> RT:
  RNode{5998, 6000, RNode{5952, 5971, RTip{}, RNode{5984, 5996, RTip{}, RTip{}}}, RNode{6016, 6099, RNode{6002, 6003, RTip{}, RTip{}}, RNode{6103, 6103, RTip{}, RTip{}}}}

def t54_2643() -> RT:
  RNode{6159, 6169, RNode{6112, 6121, RTip{}, RNode{6155, 6157, RTip{}, RTip{}}}, RNode{6176, 6264, RTip{}, RNode{6272, 6314, RTip{}, RTip{}}}}

def t54_2644() -> RT:
  RNode{6448, 6459, RNode{6400, 6430, RTip{}, RNode{6432, 6443, RTip{}, RTip{}}}, RNode{6470, 6509, RTip{}, RNode{6512, 6516, RTip{}, RTip{}}}}

def t54_2645() -> RT:
  RNode{6656, 6683, RNode{6576, 6601, RTip{}, RNode{6608, 6618, RTip{}, RTip{}}}, RNode{6688, 6750, RTip{}, RNode{6752, 6780, RTip{}, RTip{}}}}

def t54_2646() -> RT:
  RNode{6832, 6845, RNode{6800, 6809, RTip{}, RNode{6823, 6823, RTip{}, RTip{}}}, RNode{6912, 6988, RNode{6847, 6862, RTip{}, RTip{}}, RNode{6992, 7001, RTip{}, RTip{}}}}

def t54_2647() -> RT:
  RNode{7232, 7241, RNode{7040, 7155, RTip{}, RNode{7168, 7223, RTip{}, RTip{}}}, RNode{7245, 7293, RTip{}, RNode{7296, 7306, RTip{}, RTip{}}}}

def t54_2648() -> RT:
  RNode{7380, 7418, RNode{7357, 7359, RTip{}, RNode{7376, 7378, RTip{}, RTip{}}}, RNode{7424, 7957, RTip{}, RNode{7960, 7965, RTip{}, RTip{}}}}

def t54_2649() -> RT:
  RNode{8025, 8025, RNode{8008, 8013, RTip{}, RNode{8016, 8023, RTip{}, RTip{}}}, RNode{8027, 8027, RTip{}, RNode{8029, 8029, RTip{}, RTip{}}}}

def t54_2650() -> RT:
  RNode{8126, 8126, RNode{8064, 8116, RTip{}, RNode{8118, 8124, RTip{}, RTip{}}}, RNode{8134, 8140, RNode{8130, 8132, RTip{}, RTip{}}, RNode{8144, 8147, RTip{}, RTip{}}}}

def t54_2634() -> RT:
  RNode{6108, 6109, RNode{4792, 4798, RNode{4295, 4295, RNode{3974, 3991, t54_2635(), t54_2636()}, RNode{4696, 4696, t54_2637(), t54_2638()}}, RNode{5121, 5740, RNode{4888, 4954, t54_2639(), t54_2640()}, RNode{5919, 5940, t54_2641(), t54_2642()}}}, RNode{7019, 7027, RNode{6528, 6571, RNode{6320, 6389, t54_2643(), t54_2644()}, RNode{6783, 6793, t54_2645(), t54_2646()}}, RNode{7968, 8005, RNode{7312, 7354, t54_2647(), t54_2648()}, RNode{8031, 8061, t54_2649(), t54_2650()}}}}

def t54_2652() -> RT:
  RNode{8182, 8188, RNode{8160, 8172, RTip{}, RNode{8178, 8180, RTip{}, RTip{}}}, RNode{8204, 8205, RTip{}, RNode{8255, 8256, RTip{}, RTip{}}}}

def t54_2653() -> RT:
  RNode{8336, 8348, RNode{8305, 8305, RTip{}, RNode{8319, 8319, RTip{}, RTip{}}}, RNode{8400, 8412, RTip{}, RNode{8417, 8417, RTip{}, RTip{}}}}

def t54_2654() -> RT:
  RNode{8458, 8467, RNode{8450, 8450, RTip{}, RNode{8455, 8455, RTip{}, RTip{}}}, RNode{8469, 8469, RTip{}, RNode{8472, 8477, RTip{}, RTip{}}}}

def t54_2655() -> RT:
  RNode{8490, 8505, RNode{8486, 8486, RTip{}, RNode{8488, 8488, RTip{}, RTip{}}}, RNode{8517, 8521, RNode{8508, 8511, RTip{}, RTip{}}, RNode{8526, 8526, RTip{}, RTip{}}}}

def t54_2656() -> RT:
  RNode{11520, 11557, RNode{11264, 11492, RTip{}, RNode{11499, 11507, RTip{}, RTip{}}}, RNode{11559, 11559, RTip{}, RNode{11565, 11565, RTip{}, RTip{}}}}

def t54_2657() -> RT:
  RNode{11680, 11686, RNode{11631, 11631, RTip{}, RNode{11647, 11670, RTip{}, RTip{}}}, RNode{11688, 11694, RTip{}, RNode{11696, 11702, RTip{}, RTip{}}}}

def t54_2658() -> RT:
  RNode{11728, 11734, RNode{11712, 11718, RTip{}, RNode{11720, 11726, RTip{}, RTip{}}}, RNode{11736, 11742, RTip{}, RNode{11744, 11775, RTip{}, RTip{}}}}

def t54_2659() -> RT:
  RNode{12344, 12348, RNode{12321, 12335, RTip{}, RNode{12337, 12341, RTip{}, RTip{}}}, RNode{12441, 12447, RNode{12353, 12438, RTip{}, RTip{}}, RNode{12449, 12543, RTip{}, RTip{}}}}

def t54_2660() -> RT:
  RNode{12784, 12799, RNode{12593, 12686, RTip{}, RNode{12704, 12735, RTip{}, RTip{}}}, RNode{13312, 19903, RTip{}, RNode{19968, 42124, RTip{}, RTip{}}}}

def t54_2661() -> RT:
  RNode{42560, 42607, RNode{42240, 42508, RTip{}, RNode{42512, 42539, RTip{}, RTip{}}}, RNode{42612, 42621, RTip{}, RNode{42623, 42737, RTip{}, RTip{}}}}

def t54_2662() -> RT:
  RNode{42960, 42961, RNode{42786, 42888, RTip{}, RNode{42891, 42957, RTip{}, RTip{}}}, RNode{42963, 42963, RTip{}, RNode{42965, 42972, RTip{}, RTip{}}}}

def t54_2663() -> RT:
  RNode{43136, 43205, RNode{43052, 43052, RTip{}, RNode{43072, 43123, RTip{}, RTip{}}}, RNode{43232, 43255, RNode{43216, 43225, RTip{}, RTip{}}, RNode{43259, 43259, RTip{}, RTip{}}}}

def t54_2664() -> RT:
  RNode{43392, 43456, RNode{43312, 43347, RTip{}, RNode{43360, 43388, RTip{}, RTip{}}}, RNode{43471, 43481, RTip{}, RNode{43488, 43518, RTip{}, RTip{}}}}

def t54_2665() -> RT:
  RNode{43616, 43638, RNode{43584, 43597, RTip{}, RNode{43600, 43609, RTip{}, RTip{}}}, RNode{43642, 43714, RTip{}, RNode{43739, 43741, RTip{}, RTip{}}}}

def t54_2666() -> RT:
  RNode{43785, 43790, RNode{43762, 43766, RTip{}, RNode{43777, 43782, RTip{}, RTip{}}}, RNode{43793, 43798, RTip{}, RNode{43808, 43814, RTip{}, RTip{}}}}

def t54_2667() -> RT:
  RNode{43888, 44010, RNode{43824, 43866, RTip{}, RNode{43868, 43881, RTip{}, RTip{}}}, RNode{44016, 44025, RNode{44012, 44013, RTip{}, RTip{}}, RNode{44032, 55203, RTip{}, RTip{}}}}

def t54_2651() -> RT:
  RNode{12549, 12591, RNode{8544, 8584, RNode{8421, 8432, RNode{8276, 8276, t54_2652(), t54_2653()}, RNode{8484, 8484, t54_2654(), t54_2655()}}, RNode{11704, 11710, RNode{11568, 11623, t54_2656(), t54_2657()}, RNode{12293, 12295, t54_2658(), t54_2659()}}}, RNode{43261, 43309, RNode{42775, 42783, RNode{42192, 42237, t54_2660(), t54_2661()}, RNode{42994, 43047, t54_2662(), t54_2663()}}, RNode{43744, 43759, RNode{43520, 43574, t54_2664(), t54_2665()}, RNode{43816, 43822, t54_2666(), t54_2667()}}}}

def t54_2669() -> RT:
  RNode{64112, 64217, RNode{55243, 55291, RTip{}, RNode{63744, 64109, RTip{}, RTip{}}}, RNode{64256, 64262, RTip{}, RNode{64275, 64279, RTip{}, RTip{}}}}

def t54_2670() -> RT:
  RNode{64318, 64318, RNode{64298, 64310, RTip{}, RNode{64312, 64316, RTip{}, RTip{}}}, RNode{64320, 64321, RTip{}, RNode{64323, 64324, RTip{}, RTip{}}}}

def t54_2671() -> RT:
  RNode{64914, 64967, RNode{64467, 64829, RTip{}, RNode{64848, 64911, RTip{}, RTip{}}}, RNode{65008, 65019, RTip{}, RNode{65024, 65039, RTip{}, RTip{}}}}

def t54_2672() -> RT:
  RNode{65136, 65140, RNode{65075, 65076, RTip{}, RNode{65101, 65103, RTip{}, RTip{}}}, RNode{65142, 65276, RTip{}, RNode{65296, 65305, RTip{}, RTip{}}}}

def t54_2673() -> RT:
  RNode{65381, 65470, RNode{65343, 65343, RTip{}, RNode{65345, 65370, RTip{}, RTip{}}}, RNode{65474, 65479, RTip{}, RNode{65482, 65487, RTip{}, RTip{}}}}

def t54_2674() -> RT:
  RNode{65549, 65574, RNode{65498, 65500, RTip{}, RNode{65536, 65547, RTip{}, RTip{}}}, RNode{65576, 65594, RTip{}, RNode{65596, 65597, RTip{}, RTip{}}}}

def t54_2675() -> RT:
  RNode{65856, 65908, RNode{65616, 65629, RTip{}, RNode{65664, 65786, RTip{}, RTip{}}}, RNode{66045, 66045, RTip{}, RNode{66176, 66204, RTip{}, RTip{}}}}

def t54_2676() -> RT:
  RNode{66349, 66378, RNode{66272, 66272, RTip{}, RNode{66304, 66335, RTip{}, RTip{}}}, RNode{66432, 66461, RNode{66384, 66426, RTip{}, RTip{}}, RNode{66464, 66499, RTip{}, RTip{}}}}

def t54_2677() -> RT:
  RNode{66720, 66729, RNode{66513, 66517, RTip{}, RNode{66560, 66717, RTip{}, RTip{}}}, RNode{66736, 66771, RTip{}, RNode{66776, 66811, RTip{}, RTip{}}}}

def t54_2678() -> RT:
  RNode{66940, 66954, RNode{66864, 66915, RTip{}, RNode{66928, 66938, RTip{}, RTip{}}}, RNode{66956, 66962, RTip{}, RNode{66964, 66965, RTip{}, RTip{}}}}

def t54_2679() -> RT:
  RNode{67003, 67004, RNode{66979, 66993, RTip{}, RNode{66995, 67001, RTip{}, RTip{}}}, RNode{67008, 67059, RTip{}, RNode{67072, 67382, RTip{}, RTip{}}}}

def t54_2680() -> RT:
  RNode{67463, 67504, RNode{67424, 67431, RTip{}, RNode{67456, 67461, RTip{}, RTip{}}}, RNode{67584, 67589, RNode{67506, 67514, RTip{}, RTip{}}, RNode{67592, 67592, RTip{}, RTip{}}}}

def t54_2681() -> RT:
  RNode{67647, 67669, RNode{67639, 67640, RTip{}, RNode{67644, 67644, RTip{}, RTip{}}}, RNode{67680, 67702, RTip{}, RNode{67712, 67742, RTip{}, RTip{}}}}

def t54_2682() -> RT:
  RNode{67872, 67897, RNode{67828, 67829, RTip{}, RNode{67840, 67861, RTip{}, RTip{}}}, RNode{67968, 68023, RTip{}, RNode{68030, 68031, RTip{}, RTip{}}}}

def t54_2683() -> RT:
  RNode{68117, 68119, RNode{68101, 68102, RTip{}, RNode{68108, 68115, RTip{}, RTip{}}}, RNode{68121, 68149, RTip{}, RNode{68152, 68154, RTip{}, RTip{}}}}

def t54_2684() -> RT:
  RNode{68288, 68295, RNode{68192, 68220, RTip{}, RNode{68224, 68252, RTip{}, RTip{}}}, RNode{68352, 68405, RNode{68297, 68326, RTip{}, RTip{}}, RNode{68416, 68437, RTip{}, RTip{}}}}

def t54_2668() -> RT:
  RNode{66504, 66511, RNode{65313, 65338, RNode{64326, 64433, RNode{64285, 64296, t54_2669(), t54_2670()}, RNode{65056, 65071, t54_2671(), t54_2672()}}, RNode{65599, 65613, RNode{65490, 65495, t54_2673(), t54_2674()}, RNode{66208, 66256, t54_2675(), t54_2676()}}}, RNode{67594, 67637, RNode{66967, 66977, RNode{66816, 66855, t54_2677(), t54_2678()}, RNode{67392, 67413, t54_2679(), t54_2680()}}, RNode{68096, 68099, RNode{67808, 67826, t54_2681(), t54_2682()}, RNode{68159, 68159, t54_2683(), t54_2684()}}}}

def t54_2686() -> RT:
  RNode{68736, 68786, RNode{68480, 68497, RTip{}, RNode{68608, 68680, RTip{}, RTip{}}}, RNode{68800, 68850, RTip{}, RNode{68864, 68903, RTip{}, RTip{}}}}

def t54_2687() -> RT:
  RNode{68975, 68997, RNode{68928, 68965, RTip{}, RNode{68969, 68973, RTip{}, RTip{}}}, RNode{69248, 69289, RTip{}, RNode{69291, 69292, RTip{}, RTip{}}}}

def t54_2688() -> RT:
  RNode{69415, 69415, RNode{69314, 69316, RTip{}, RNode{69372, 69404, RTip{}, RTip{}}}, RNode{69424, 69456, RTip{}, RNode{69488, 69509, RTip{}, RTip{}}}}

def t54_2689() -> RT:
  RNode{69734, 69749, RNode{69600, 69622, RTip{}, RNode{69632, 69702, RTip{}, RTip{}}}, RNode{69759, 69818, RTip{}, RNode{69826, 69826, RTip{}, RTip{}}}}

def t54_2690() -> RT:
  RNode{69942, 69951, RNode{69872, 69881, RTip{}, RNode{69888, 69940, RTip{}, RTip{}}}, RNode{69956, 69959, RTip{}, RNode{69968, 70003, RTip{}, RTip{}}}}

def t54_2691() -> RT:
  RNode{70094, 70106, RNode{70016, 70084, RTip{}, RNode{70089, 70092, RTip{}, RTip{}}}, RNode{70108, 70108, RTip{}, RNode{70144, 70161, RTip{}, RTip{}}}}

def t54_2692() -> RT:
  RNode{70280, 70280, RNode{70206, 70209, RTip{}, RNode{70272, 70278, RTip{}, RTip{}}}, RNode{70282, 70285, RTip{}, RNode{70287, 70301, RTip{}, RTip{}}}}

def t54_2693() -> RT:
  RNode{70400, 70403, RNode{70320, 70378, RTip{}, RNode{70384, 70393, RTip{}, RTip{}}}, RNode{70415, 70416, RNode{70405, 70412, RTip{}, RTip{}}, RNode{70419, 70440, RTip{}, RTip{}}}}

def t54_2694() -> RT:
  RNode{70459, 70468, RNode{70450, 70451, RTip{}, RNode{70453, 70457, RTip{}, RTip{}}}, RNode{70471, 70472, RTip{}, RNode{70475, 70477, RTip{}, RTip{}}}}

def t54_2695() -> RT:
  RNode{70502, 70508, RNode{70487, 70487, RTip{}, RNode{70493, 70499, RTip{}, RTip{}}}, RNode{70512, 70516, RTip{}, RNode{70528, 70537, RTip{}, RTip{}}}}

def t54_2696() -> RT:
  RNode{70583, 70592, RNode{70542, 70542, RTip{}, RNode{70544, 70581, RTip{}, RTip{}}}, RNode{70594, 70594, RTip{}, RNode{70597, 70597, RTip{}, RTip{}}}}

def t54_2697() -> RT:
  RNode{70656, 70730, RNode{70604, 70611, RTip{}, RNode{70625, 70626, RTip{}, RTip{}}}, RNode{70750, 70753, RNode{70736, 70745, RTip{}, RTip{}}, RNode{70784, 70853, RTip{}, RTip{}}}}

def t54_2698() -> RT:
  RNode{71096, 71104, RNode{70864, 70873, RTip{}, RNode{71040, 71093, RTip{}, RTip{}}}, RNode{71128, 71133, RTip{}, RNode{71168, 71232, RTip{}, RTip{}}}}

def t54_2699() -> RT:
  RNode{71360, 71369, RNode{71248, 71257, RTip{}, RNode{71296, 71352, RTip{}, RTip{}}}, RNode{71376, 71395, RTip{}, RNode{71424, 71450, RTip{}, RTip{}}}}

def t54_2700() -> RT:
  RNode{71680, 71738, RNode{71472, 71481, RTip{}, RNode{71488, 71494, RTip{}, RTip{}}}, RNode{71840, 71913, RTip{}, RNode{71935, 71942, RTip{}, RTip{}}}}

def t54_2701() -> RT:
  RNode{71960, 71989, RNode{71948, 71955, RTip{}, RNode{71957, 71958, RTip{}, RTip{}}}, RNode{71995, 72003, RNode{71991, 71992, RTip{}, RTip{}}, RNode{72016, 72025, RTip{}, RTip{}}}}

def t54_2685() -> RT:
  RNode{70442, 70448, RNode{69840, 69864, RNode{69296, 69297, RNode{68912, 68921, t54_2686(), t54_2687()}, RNode{69552, 69572, t54_2688(), t54_2689()}}, RNode{70163, 70199, RNode{70006, 70006, t54_2690(), t54_2691()}, RNode{70303, 70312, t54_2692(), t54_2693()}}}, RNode{70855, 70855, RNode{70539, 70539, RNode{70480, 70480, t54_2694(), t54_2695()}, RNode{70599, 70602, t54_2696(), t54_2697()}}, RNode{71453, 71467, RNode{71236, 71236, t54_2698(), t54_2699()}, RNode{71945, 71945, t54_2700(), t54_2701()}}}}

def t54_2703() -> RT:
  RNode{72163, 72164, RNode{72106, 72151, RTip{}, RNode{72154, 72161, RTip{}, RTip{}}}, RNode{72192, 72254, RTip{}, RNode{72263, 72263, RTip{}, RTip{}}}}

def t54_2704() -> RT:
  RNode{72640, 72672, RNode{72349, 72349, RTip{}, RNode{72368, 72440, RTip{}, RTip{}}}, RNode{72688, 72697, RTip{}, RNode{72704, 72712, RTip{}, RTip{}}}}

def t54_2705() -> RT:
  RNode{72818, 72847, RNode{72760, 72768, RTip{}, RNode{72784, 72793, RTip{}, RTip{}}}, RNode{72850, 72871, RTip{}, RNode{72873, 72886, RTip{}, RTip{}}}}

def t54_2706() -> RT:
  RNode{73018, 73018, RNode{72968, 72969, RTip{}, RNode{72971, 73014, RTip{}, RTip{}}}, RNode{73020, 73021, RTip{}, RNode{73023, 73031, RTip{}, RTip{}}}}

def t54_2707() -> RT:
  RNode{73066, 73102, RNode{73056, 73061, RTip{}, RNode{73063, 73064, RTip{}, RTip{}}}, RNode{73104, 73105, RTip{}, RNode{73107, 73112, RTip{}, RTip{}}}}

def t54_2708() -> RT:
  RNode{73490, 73530, RNode{73440, 73462, RTip{}, RNode{73472, 73488, RTip{}, RTip{}}}, RNode{73534, 73538, RTip{}, RNode{73552, 73562, RTip{}, RTip{}}}}

def t54_2709() -> RT:
  RNode{74880, 75075, RNode{73728, 74649, RTip{}, RNode{74752, 74862, RTip{}, RTip{}}}, RNode{77712, 77808, RTip{}, RNode{77824, 78895, RTip{}, RTip{}}}}

def t54_2710() -> RT:
  RNode{90368, 90425, RNode{78944, 82938, RTip{}, RNode{82944, 83526, RTip{}, RTip{}}}, RNode{92736, 92766, RNode{92160, 92728, RTip{}, RTip{}}, RNode{92768, 92777, RTip{}, RTip{}}}}

def t54_2711() -> RT:
  RNode{92912, 92916, RNode{92864, 92873, RTip{}, RNode{92880, 92909, RTip{}, RTip{}}}, RNode{92928, 92982, RTip{}, RNode{92992, 92995, RTip{}, RTip{}}}}

def t54_2712() -> RT:
  RNode{93504, 93548, RNode{93027, 93047, RTip{}, RNode{93053, 93071, RTip{}, RTip{}}}, RNode{93552, 93561, RTip{}, RNode{93760, 93823, RTip{}, RTip{}}}}

def t54_2713() -> RT:
  RNode{94176, 94177, RNode{94031, 94087, RTip{}, RNode{94095, 94111, RTip{}, RTip{}}}, RNode{94179, 94180, RTip{}, RNode{94192, 94193, RTip{}, RTip{}}}}

def t54_2714() -> RT:
  RNode{110576, 110579, RNode{100352, 101589, RTip{}, RNode{101631, 101640, RTip{}, RTip{}}}, RNode{110589, 110590, RNode{110581, 110587, RTip{}, RTip{}}, RNode{110592, 110882, RTip{}, RTip{}}}}

def t54_2715() -> RT:
  RNode{110948, 110951, RNode{110928, 110930, RTip{}, RNode{110933, 110933, RTip{}, RTip{}}}, RNode{110960, 111355, RTip{}, RNode{113664, 113770, RTip{}, RTip{}}}}

def t54_2716() -> RT:
  RNode{113821, 113822, RNode{113792, 113800, RTip{}, RNode{113808, 113817, RTip{}, RTip{}}}, RNode{118000, 118009, RTip{}, RNode{118528, 118573, RTip{}, RTip{}}}}

def t54_2717() -> RT:
  RNode{119163, 119170, RNode{119141, 119145, RTip{}, RNode{119149, 119154, RTip{}, RTip{}}}, RNode{119173, 119179, RTip{}, RNode{119210, 119213, RTip{}, RTip{}}}}

def t54_2718() -> RT:
  RNode{119966, 119967, RNode{119808, 119892, RTip{}, RNode{119894, 119964, RTip{}, RTip{}}}, RNode{119973, 119974, RNode{119970, 119970, RTip{}, RTip{}}, RNode{119977, 119980, RTip{}, RTip{}}}}

def t54_2702() -> RT:
  RNode{92784, 92862, RNode{73040, 73049, RNode{72714, 72758, RNode{72272, 72345, t54_2703(), t54_2704()}, RNode{72960, 72966, t54_2705(), t54_2706()}}, RNode{73648, 73648, RNode{73120, 73129, t54_2707(), t54_2708()}, RNode{78912, 78933, t54_2709(), t54_2710()}}}, RNode{110898, 110898, RNode{93952, 94026, RNode{93008, 93017, t54_2711(), t54_2712()}, RNode{94208, 100343, t54_2713(), t54_2714()}}, RNode{118576, 118598, RNode{113776, 113788, t54_2715(), t54_2716()}, RNode{119362, 119364, t54_2717(), t54_2718()}}}}

def t54_2720() -> RT:
  RNode{120005, 120069, RNode{119995, 119995, RTip{}, RNode{119997, 120003, RTip{}, RTip{}}}, RNode{120071, 120074, RTip{}, RNode{120077, 120084, RTip{}, RTip{}}}}

def t54_2721() -> RT:
  RNode{120128, 120132, RNode{120094, 120121, RTip{}, RNode{120123, 120126, RTip{}, RTip{}}}, RNode{120134, 120134, RTip{}, RNode{120138, 120144, RTip{}, RTip{}}}}

def t54_2722() -> RT:
  RNode{120540, 120570, RNode{120488, 120512, RTip{}, RNode{120514, 120538, RTip{}, RTip{}}}, RNode{120572, 120596, RTip{}, RNode{120598, 120628, RTip{}, RTip{}}}}

def t54_2723() -> RT:
  RNode{120714, 120744, RNode{120656, 120686, RTip{}, RNode{120688, 120712, RTip{}, RTip{}}}, RNode{120772, 120779, RNode{120746, 120770, RTip{}, RTip{}}, RNode{120782, 120831, RTip{}, RTip{}}}}

def t54_2724() -> RT:
  RNode{121476, 121476, RNode{121403, 121452, RTip{}, RNode{121461, 121461, RTip{}, RTip{}}}, RNode{121499, 121503, RTip{}, RNode{121505, 121519, RTip{}, RTip{}}}}

def t54_2725() -> RT:
  RNode{122888, 122904, RNode{122661, 122666, RTip{}, RNode{122880, 122886, RTip{}, RTip{}}}, RNode{122907, 122913, RTip{}, RNode{122915, 122916, RTip{}, RTip{}}}}

def t54_2726() -> RT:
  RNode{123136, 123180, RNode{122928, 122989, RTip{}, RNode{123023, 123023, RTip{}, RTip{}}}, RNode{123184, 123197, RTip{}, RNode{123200, 123209, RTip{}, RTip{}}}}

def t54_2727() -> RT:
  RNode{124112, 124153, RNode{123536, 123566, RTip{}, RNode{123584, 123641, RTip{}, RTip{}}}, RNode{124896, 124902, RNode{124368, 124410, RTip{}, RTip{}}, RNode{124904, 124907, RTip{}, RTip{}}}}

def t54_2728() -> RT:
  RNode{125136, 125142, RNode{124912, 124926, RTip{}, RNode{124928, 125124, RTip{}, RTip{}}}, RNode{125184, 125259, RTip{}, RNode{125264, 125273, RTip{}, RTip{}}}}

def t54_2729() -> RT:
  RNode{126500, 126500, RNode{126469, 126495, RTip{}, RNode{126497, 126498, RTip{}, RTip{}}}, RNode{126503, 126503, RTip{}, RNode{126505, 126514, RTip{}, RTip{}}}}

def t54_2730() -> RT:
  RNode{126530, 126530, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}, RNode{126535, 126535, RTip{}, RNode{126537, 126537, RTip{}, RTip{}}}}

def t54_2731() -> RT:
  RNode{126548, 126548, RNode{126541, 126543, RTip{}, RNode{126545, 126546, RTip{}, RTip{}}}, RNode{126553, 126553, RNode{126551, 126551, RTip{}, RTip{}}, RNode{126555, 126555, RTip{}, RTip{}}}}

def t54_2732() -> RT:
  RNode{126564, 126564, RNode{126559, 126559, RTip{}, RNode{126561, 126562, RTip{}, RTip{}}}, RNode{126567, 126570, RTip{}, RNode{126572, 126578, RTip{}, RTip{}}}}

def t54_2733() -> RT:
  RNode{126592, 126601, RNode{126585, 126588, RTip{}, RNode{126590, 126590, RTip{}, RTip{}}}, RNode{126603, 126619, RTip{}, RNode{126625, 126627, RTip{}, RTip{}}}}

def t54_2734() -> RT:
  RNode{131072, 173791, RNode{126635, 126651, RTip{}, RNode{130032, 130041, RTip{}, RTip{}}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t54_2735() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{201552, 205743, RNode{196608, 201546, RTip{}, RTip{}}, RNode{917760, 917999, RTip{}, RTip{}}}}

def t54_2719() -> RT:
  RNode{124909, 124910, RNode{121344, 121398, RNode{120146, 120485, RNode{120086, 120092, t54_2720(), t54_2721()}, RNode{120630, 120654, t54_2722(), t54_2723()}}, RNode{122918, 122922, RNode{122624, 122654, t54_2724(), t54_2725()}, RNode{123214, 123214, t54_2726(), t54_2727()}}}, RNode{126557, 126557, RNode{126516, 126519, RNode{126464, 126467, t54_2728(), t54_2729()}, RNode{126539, 126539, t54_2730(), t54_2731()}}, RNode{126629, 126633, RNode{126580, 126583, t54_2732(), t54_2733()}, RNode{178208, 183969, t54_2734(), t54_2735()}}}}

def t54() -> RT:
  RNode{55216, 55238, RNode{3893, 3893, RNode{2768, 2768, t54_2600(), t54_2617()}, RNode{8150, 8155, t54_2634(), t54_2651()}}, RNode{72096, 72103, RNode{68448, 68466, t54_2668(), t54_2685()}, RNode{119982, 119993, t54_2702(), t54_2719()}}}

def up_54(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t54(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t54(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t54(), True{}, RTip{}, RTip{}}

# \p{XID_Start}: 684 ranges
def t55_2737() -> RT:
  RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RNode{181, 181, RTip{}, RTip{}}}}

def t55_2738() -> RT:
  RNode{216, 246, RNode{192, 214, RTip{}, RTip{}}, RNode{248, 705, RTip{}, RNode{710, 721, RTip{}, RTip{}}}}

def t55_2739() -> RT:
  RNode{750, 750, RNode{748, 748, RTip{}, RTip{}}, RNode{880, 884, RTip{}, RNode{886, 887, RTip{}, RTip{}}}}

def t55_2740() -> RT:
  RNode{904, 906, RNode{895, 895, RTip{}, RNode{902, 902, RTip{}, RTip{}}}, RNode{908, 908, RTip{}, RNode{910, 929, RTip{}, RTip{}}}}

def t55_2741() -> RT:
  RNode{1162, 1327, RNode{1015, 1153, RTip{}, RTip{}}, RNode{1329, 1366, RTip{}, RNode{1369, 1369, RTip{}, RTip{}}}}

def t55_2742() -> RT:
  RNode{1519, 1522, RNode{1488, 1514, RTip{}, RTip{}}, RNode{1568, 1610, RTip{}, RNode{1646, 1647, RTip{}, RTip{}}}}

def t55_2743() -> RT:
  RNode{1765, 1766, RNode{1749, 1749, RTip{}, RTip{}}, RNode{1774, 1775, RTip{}, RNode{1786, 1788, RTip{}, RTip{}}}}

def t55_2744() -> RT:
  RNode{1869, 1957, RNode{1808, 1808, RTip{}, RNode{1810, 1839, RTip{}, RTip{}}}, RNode{1969, 1969, RTip{}, RNode{1994, 2026, RTip{}, RTip{}}}}

def t55_2745() -> RT:
  RNode{2048, 2069, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2074, 2074, RTip{}, RNode{2084, 2084, RTip{}, RTip{}}}}

def t55_2746() -> RT:
  RNode{2144, 2154, RNode{2112, 2136, RTip{}, RTip{}}, RNode{2160, 2183, RTip{}, RNode{2185, 2190, RTip{}, RTip{}}}}

def t55_2747() -> RT:
  RNode{2365, 2365, RNode{2308, 2361, RTip{}, RTip{}}, RNode{2384, 2384, RTip{}, RNode{2392, 2401, RTip{}, RTip{}}}}

def t55_2748() -> RT:
  RNode{2451, 2472, RNode{2437, 2444, RTip{}, RNode{2447, 2448, RTip{}, RTip{}}}, RNode{2474, 2480, RTip{}, RNode{2482, 2482, RTip{}, RTip{}}}}

def t55_2749() -> RT:
  RNode{2510, 2510, RNode{2493, 2493, RTip{}, RTip{}}, RNode{2524, 2525, RTip{}, RNode{2527, 2529, RTip{}, RTip{}}}}

def t55_2750() -> RT:
  RNode{2575, 2576, RNode{2556, 2556, RTip{}, RNode{2565, 2570, RTip{}, RTip{}}}, RNode{2579, 2600, RTip{}, RNode{2602, 2608, RTip{}, RTip{}}}}

def t55_2751() -> RT:
  RNode{2616, 2617, RNode{2613, 2614, RTip{}, RTip{}}, RNode{2649, 2652, RTip{}, RNode{2654, 2654, RTip{}, RTip{}}}}

def t55_2752() -> RT:
  RNode{2707, 2728, RNode{2693, 2701, RTip{}, RNode{2703, 2705, RTip{}, RTip{}}}, RNode{2730, 2736, RTip{}, RNode{2738, 2739, RTip{}, RTip{}}}}

def t55_2736() -> RT:
  RNode{2036, 2037, RNode{931, 1013, RNode{736, 740, RNode{186, 186, t55_2737(), t55_2738()}, RNode{891, 893, t55_2739(), t55_2740()}}, RNode{1649, 1747, RNode{1376, 1416, t55_2741(), t55_2742()}, RNode{1791, 1791, t55_2743(), t55_2744()}}}, RNode{2486, 2489, RNode{2208, 2249, RNode{2088, 2088, t55_2745(), t55_2746()}, RNode{2417, 2432, t55_2747(), t55_2748()}}, RNode{2610, 2611, RNode{2544, 2545, t55_2749(), t55_2750()}, RNode{2674, 2676, t55_2751(), t55_2752()}}}}

def t55_2754() -> RT:
  RNode{2768, 2768, RNode{2749, 2749, RTip{}, RTip{}}, RNode{2784, 2785, RTip{}, RNode{2809, 2809, RTip{}, RTip{}}}}

def t55_2755() -> RT:
  RNode{2835, 2856, RNode{2831, 2832, RTip{}, RTip{}}, RNode{2858, 2864, RTip{}, RNode{2866, 2867, RTip{}, RTip{}}}}

def t55_2756() -> RT:
  RNode{2908, 2909, RNode{2877, 2877, RTip{}, RTip{}}, RNode{2911, 2913, RTip{}, RNode{2929, 2929, RTip{}, RTip{}}}}

def t55_2757() -> RT:
  RNode{2962, 2965, RNode{2949, 2954, RTip{}, RNode{2958, 2960, RTip{}, RTip{}}}, RNode{2969, 2970, RTip{}, RNode{2972, 2972, RTip{}, RTip{}}}}

def t55_2758() -> RT:
  RNode{2984, 2986, RNode{2979, 2980, RTip{}, RTip{}}, RNode{2990, 3001, RTip{}, RNode{3024, 3024, RTip{}, RTip{}}}}

def t55_2759() -> RT:
  RNode{3114, 3129, RNode{3086, 3088, RTip{}, RNode{3090, 3112, RTip{}, RTip{}}}, RNode{3133, 3133, RTip{}, RNode{3160, 3162, RTip{}, RTip{}}}}

def t55_2760() -> RT:
  RNode{3200, 3200, RNode{3168, 3169, RTip{}, RTip{}}, RNode{3205, 3212, RTip{}, RNode{3214, 3216, RTip{}, RTip{}}}}

def t55_2761() -> RT:
  RNode{3261, 3261, RNode{3242, 3251, RTip{}, RNode{3253, 3257, RTip{}, RTip{}}}, RNode{3293, 3294, RTip{}, RNode{3296, 3297, RTip{}, RTip{}}}}

def t55_2762() -> RT:
  RNode{3342, 3344, RNode{3332, 3340, RTip{}, RTip{}}, RNode{3346, 3386, RTip{}, RNode{3389, 3389, RTip{}, RTip{}}}}

def t55_2763() -> RT:
  RNode{3423, 3425, RNode{3412, 3414, RTip{}, RTip{}}, RNode{3450, 3455, RTip{}, RNode{3461, 3478, RTip{}, RTip{}}}}

def t55_2764() -> RT:
  RNode{3517, 3517, RNode{3507, 3515, RTip{}, RTip{}}, RNode{3520, 3526, RTip{}, RNode{3585, 3632, RTip{}, RTip{}}}}

def t55_2765() -> RT:
  RNode{3716, 3716, RNode{3648, 3654, RTip{}, RNode{3713, 3714, RTip{}, RTip{}}}, RNode{3718, 3722, RTip{}, RNode{3724, 3747, RTip{}, RTip{}}}}

def t55_2766() -> RT:
  RNode{3762, 3762, RNode{3751, 3760, RTip{}, RTip{}}, RNode{3773, 3773, RTip{}, RNode{3776, 3780, RTip{}, RTip{}}}}

def t55_2767() -> RT:
  RNode{3904, 3911, RNode{3804, 3807, RTip{}, RNode{3840, 3840, RTip{}, RTip{}}}, RNode{3913, 3948, RTip{}, RNode{3976, 3980, RTip{}, RTip{}}}}

def t55_2768() -> RT:
  RNode{4176, 4181, RNode{4159, 4159, RTip{}, RTip{}}, RNode{4186, 4189, RTip{}, RNode{4193, 4193, RTip{}, RTip{}}}}

def t55_2769() -> RT:
  RNode{4238, 4238, RNode{4206, 4208, RTip{}, RNode{4213, 4225, RTip{}, RTip{}}}, RNode{4256, 4293, RTip{}, RNode{4295, 4295, RTip{}, RTip{}}}}

def t55_2753() -> RT:
  RNode{3313, 3314, RNode{2974, 2975, RNode{2869, 2873, RNode{2821, 2828, t55_2754(), t55_2755()}, RNode{2947, 2947, t55_2756(), t55_2757()}}, RNode{3165, 3165, RNode{3077, 3084, t55_2758(), t55_2759()}, RNode{3218, 3240, t55_2760(), t55_2761()}}}, RNode{3749, 3749, RNode{3482, 3505, RNode{3406, 3406, t55_2762(), t55_2763()}, RNode{3634, 3634, t55_2764(), t55_2765()}}, RNode{4096, 4138, RNode{3782, 3782, t55_2766(), t55_2767()}, RNode{4197, 4198, t55_2768(), t55_2769()}}}}

def t55_2771() -> RT:
  RNode{4348, 4680, RNode{4304, 4346, RTip{}, RTip{}}, RNode{4682, 4685, RTip{}, RNode{4688, 4694, RTip{}, RTip{}}}}

def t55_2772() -> RT:
  RNode{4704, 4744, RNode{4698, 4701, RTip{}, RTip{}}, RNode{4746, 4749, RTip{}, RNode{4752, 4784, RTip{}, RTip{}}}}

def t55_2773() -> RT:
  RNode{4800, 4800, RNode{4792, 4798, RTip{}, RTip{}}, RNode{4802, 4805, RTip{}, RNode{4808, 4822, RTip{}, RTip{}}}}

def t55_2774() -> RT:
  RNode{4992, 5007, RNode{4882, 4885, RTip{}, RNode{4888, 4954, RTip{}, RTip{}}}, RNode{5024, 5109, RTip{}, RNode{5112, 5117, RTip{}, RTip{}}}}

def t55_2775() -> RT:
  RNode{5761, 5786, RNode{5743, 5759, RTip{}, RTip{}}, RNode{5792, 5866, RTip{}, RNode{5870, 5880, RTip{}, RTip{}}}}

def t55_2776() -> RT:
  RNode{5952, 5969, RNode{5919, 5937, RTip{}, RTip{}}, RNode{5984, 5996, RTip{}, RNode{5998, 6000, RTip{}, RTip{}}}}

def t55_2777() -> RT:
  RNode{6108, 6108, RNode{6103, 6103, RTip{}, RTip{}}, RNode{6176, 6264, RTip{}, RNode{6272, 6312, RTip{}, RTip{}}}}

def t55_2778() -> RT:
  RNode{6480, 6509, RNode{6320, 6389, RTip{}, RNode{6400, 6430, RTip{}, RTip{}}}, RNode{6512, 6516, RTip{}, RNode{6528, 6571, RTip{}, RTip{}}}}

def t55_2779() -> RT:
  RNode{6688, 6740, RNode{6656, 6678, RTip{}, RTip{}}, RNode{6823, 6823, RTip{}, RNode{6917, 6963, RTip{}, RTip{}}}}

def t55_2780() -> RT:
  RNode{7086, 7087, RNode{7043, 7072, RTip{}, RTip{}}, RNode{7098, 7141, RTip{}, RNode{7168, 7203, RTip{}, RTip{}}}}

def t55_2781() -> RT:
  RNode{7296, 7306, RNode{7258, 7293, RTip{}, RTip{}}, RNode{7312, 7354, RTip{}, RNode{7357, 7359, RTip{}, RTip{}}}}

def t55_2782() -> RT:
  RNode{7418, 7418, RNode{7406, 7411, RTip{}, RNode{7413, 7414, RTip{}, RTip{}}}, RNode{7424, 7615, RTip{}, RNode{7680, 7957, RTip{}, RTip{}}}}

def t55_2783() -> RT:
  RNode{8008, 8013, RNode{7968, 8005, RTip{}, RTip{}}, RNode{8016, 8023, RTip{}, RNode{8025, 8025, RTip{}, RTip{}}}}

def t55_2784() -> RT:
  RNode{8064, 8116, RNode{8029, 8029, RTip{}, RNode{8031, 8061, RTip{}, RTip{}}}, RNode{8118, 8124, RTip{}, RNode{8126, 8126, RTip{}, RTip{}}}}

def t55_2785() -> RT:
  RNode{8144, 8147, RNode{8134, 8140, RTip{}, RTip{}}, RNode{8150, 8155, RTip{}, RNode{8160, 8172, RTip{}, RTip{}}}}

def t55_2786() -> RT:
  RNode{8319, 8319, RNode{8182, 8188, RTip{}, RNode{8305, 8305, RTip{}, RTip{}}}, RNode{8336, 8348, RTip{}, RNode{8450, 8450, RTip{}, RTip{}}}}

def t55_2770() -> RT:
  RNode{6576, 6601, RNode{5121, 5740, RNode{4786, 4789, RNode{4696, 4696, t55_2771(), t55_2772()}, RNode{4824, 4880, t55_2773(), t55_2774()}}, RNode{6016, 6067, RNode{5888, 5905, t55_2775(), t55_2776()}, RNode{6314, 6314, t55_2777(), t55_2778()}}}, RNode{7960, 7965, RNode{7245, 7247, RNode{6981, 6988, t55_2779(), t55_2780()}, RNode{7401, 7404, t55_2781(), t55_2782()}}, RNode{8130, 8132, RNode{8027, 8027, t55_2783(), t55_2784()}, RNode{8178, 8180, t55_2785(), t55_2786()}}}}

def t55_2788() -> RT:
  RNode{8469, 8469, RNode{8458, 8467, RTip{}, RTip{}}, RNode{8472, 8477, RTip{}, RNode{8484, 8484, RTip{}, RTip{}}}}

def t55_2789() -> RT:
  RNode{8490, 8505, RNode{8488, 8488, RTip{}, RTip{}}, RNode{8508, 8511, RTip{}, RNode{8517, 8521, RTip{}, RTip{}}}}

def t55_2790() -> RT:
  RNode{11264, 11492, RNode{8544, 8584, RTip{}, RTip{}}, RNode{11499, 11502, RTip{}, RNode{11506, 11507, RTip{}, RTip{}}}}

def t55_2791() -> RT:
  RNode{11568, 11623, RNode{11559, 11559, RTip{}, RNode{11565, 11565, RTip{}, RTip{}}}, RNode{11631, 11631, RTip{}, RNode{11648, 11670, RTip{}, RTip{}}}}

def t55_2792() -> RT:
  RNode{11696, 11702, RNode{11688, 11694, RTip{}, RTip{}}, RNode{11704, 11710, RTip{}, RNode{11712, 11718, RTip{}, RTip{}}}}

def t55_2793() -> RT:
  RNode{12293, 12295, RNode{11728, 11734, RTip{}, RNode{11736, 11742, RTip{}, RTip{}}}, RNode{12321, 12329, RTip{}, RNode{12337, 12341, RTip{}, RTip{}}}}

def t55_2794() -> RT:
  RNode{12445, 12447, RNode{12353, 12438, RTip{}, RTip{}}, RNode{12449, 12538, RTip{}, RNode{12540, 12543, RTip{}, RTip{}}}}

def t55_2795() -> RT:
  RNode{12784, 12799, RNode{12593, 12686, RTip{}, RNode{12704, 12735, RTip{}, RTip{}}}, RNode{13312, 19903, RTip{}, RNode{19968, 42124, RTip{}, RTip{}}}}

def t55_2796() -> RT:
  RNode{42512, 42527, RNode{42240, 42508, RTip{}, RTip{}}, RNode{42538, 42539, RTip{}, RNode{42560, 42606, RTip{}, RTip{}}}}

def t55_2797() -> RT:
  RNode{42775, 42783, RNode{42656, 42735, RTip{}, RTip{}}, RNode{42786, 42888, RTip{}, RNode{42891, 42957, RTip{}, RTip{}}}}

def t55_2798() -> RT:
  RNode{42965, 42972, RNode{42963, 42963, RTip{}, RTip{}}, RNode{42994, 43009, RTip{}, RNode{43011, 43013, RTip{}, RTip{}}}}

def t55_2799() -> RT:
  RNode{43138, 43187, RNode{43020, 43042, RTip{}, RNode{43072, 43123, RTip{}, RTip{}}}, RNode{43250, 43255, RTip{}, RNode{43259, 43259, RTip{}, RTip{}}}}

def t55_2800() -> RT:
  RNode{43312, 43334, RNode{43274, 43301, RTip{}, RTip{}}, RNode{43360, 43388, RTip{}, RNode{43396, 43442, RTip{}, RTip{}}}}

def t55_2801() -> RT:
  RNode{43514, 43518, RNode{43488, 43492, RTip{}, RNode{43494, 43503, RTip{}, RTip{}}}, RNode{43520, 43560, RTip{}, RNode{43584, 43586, RTip{}, RTip{}}}}

def t55_2802() -> RT:
  RNode{43642, 43642, RNode{43616, 43638, RTip{}, RTip{}}, RNode{43646, 43695, RTip{}, RNode{43697, 43697, RTip{}, RTip{}}}}

def t55_2803() -> RT:
  RNode{43714, 43714, RNode{43705, 43709, RTip{}, RNode{43712, 43712, RTip{}, RTip{}}}, RNode{43739, 43741, RTip{}, RNode{43744, 43754, RTip{}, RTip{}}}}

def t55_2787() -> RT:
  RNode{42192, 42237, RNode{11680, 11686, RNode{8526, 8526, RNode{8486, 8486, t55_2788(), t55_2789()}, RNode{11520, 11557, t55_2790(), t55_2791()}}, RNode{12344, 12348, RNode{11720, 11726, t55_2792(), t55_2793()}, RNode{12549, 12591, t55_2794(), t55_2795()}}}, RNode{43261, 43262, RNode{42960, 42961, RNode{42623, 42653, t55_2796(), t55_2797()}, RNode{43015, 43018, t55_2798(), t55_2799()}}, RNode{43588, 43595, RNode{43471, 43471, t55_2800(), t55_2801()}, RNode{43701, 43702, t55_2802(), t55_2803()}}}}

def t55_2805() -> RT:
  RNode{43785, 43790, RNode{43777, 43782, RTip{}, RTip{}}, RNode{43793, 43798, RTip{}, RNode{43808, 43814, RTip{}, RTip{}}}}

def t55_2806() -> RT:
  RNode{43868, 43881, RNode{43824, 43866, RTip{}, RTip{}}, RNode{43888, 44002, RTip{}, RNode{44032, 55203, RTip{}, RTip{}}}}

def t55_2807() -> RT:
  RNode{63744, 64109, RNode{55243, 55291, RTip{}, RTip{}}, RNode{64112, 64217, RTip{}, RNode{64256, 64262, RTip{}, RTip{}}}}

def t55_2808() -> RT:
  RNode{64298, 64310, RNode{64285, 64285, RTip{}, RNode{64287, 64296, RTip{}, RTip{}}}, RNode{64312, 64316, RTip{}, RNode{64318, 64318, RTip{}, RTip{}}}}

def t55_2809() -> RT:
  RNode{64326, 64433, RNode{64323, 64324, RTip{}, RTip{}}, RNode{64467, 64605, RTip{}, RNode{64612, 64829, RTip{}, RTip{}}}}

def t55_2810() -> RT:
  RNode{65008, 65017, RNode{64914, 64967, RTip{}, RTip{}}, RNode{65137, 65137, RTip{}, RNode{65139, 65139, RTip{}, RTip{}}}}

def t55_2811() -> RT:
  RNode{65147, 65147, RNode{65145, 65145, RTip{}, RTip{}}, RNode{65149, 65149, RTip{}, RNode{65151, 65276, RTip{}, RTip{}}}}

def t55_2812() -> RT:
  RNode{65440, 65470, RNode{65345, 65370, RTip{}, RNode{65382, 65437, RTip{}, RTip{}}}, RNode{65474, 65479, RTip{}, RNode{65482, 65487, RTip{}, RTip{}}}}

def t55_2813() -> RT:
  RNode{65536, 65547, RNode{65498, 65500, RTip{}, RTip{}}, RNode{65549, 65574, RTip{}, RNode{65576, 65594, RTip{}, RTip{}}}}

def t55_2814() -> RT:
  RNode{65616, 65629, RNode{65599, 65613, RTip{}, RTip{}}, RNode{65664, 65786, RTip{}, RNode{65856, 65908, RTip{}, RTip{}}}}

def t55_2815() -> RT:
  RNode{66304, 66335, RNode{66208, 66256, RTip{}, RTip{}}, RNode{66349, 66378, RTip{}, RNode{66384, 66421, RTip{}, RTip{}}}}

def t55_2816() -> RT:
  RNode{66513, 66517, RNode{66464, 66499, RTip{}, RNode{66504, 66511, RTip{}, RTip{}}}, RNode{66560, 66717, RTip{}, RNode{66736, 66771, RTip{}, RTip{}}}}

def t55_2817() -> RT:
  RNode{66864, 66915, RNode{66816, 66855, RTip{}, RTip{}}, RNode{66928, 66938, RTip{}, RNode{66940, 66954, RTip{}, RTip{}}}}

def t55_2818() -> RT:
  RNode{66979, 66993, RNode{66964, 66965, RTip{}, RNode{66967, 66977, RTip{}, RTip{}}}, RNode{66995, 67001, RTip{}, RNode{67003, 67004, RTip{}, RTip{}}}}

def t55_2819() -> RT:
  RNode{67392, 67413, RNode{67072, 67382, RTip{}, RTip{}}, RNode{67424, 67431, RTip{}, RNode{67456, 67461, RTip{}, RTip{}}}}

def t55_2820() -> RT:
  RNode{67592, 67592, RNode{67506, 67514, RTip{}, RNode{67584, 67589, RTip{}, RTip{}}}, RNode{67594, 67637, RTip{}, RNode{67639, 67640, RTip{}, RTip{}}}}

def t55_2804() -> RT:
  RNode{65490, 65495, RNode{64320, 64321, RNode{55216, 55238, RNode{43816, 43822, t55_2805(), t55_2806()}, RNode{64275, 64279, t55_2807(), t55_2808()}}, RNode{65143, 65143, RNode{64848, 64911, t55_2809(), t55_2810()}, RNode{65313, 65338, t55_2811(), t55_2812()}}}, RNode{66776, 66811, RNode{66176, 66204, RNode{65596, 65597, t55_2813(), t55_2814()}, RNode{66432, 66461, t55_2815(), t55_2816()}}, RNode{67008, 67059, RNode{66956, 66962, t55_2817(), t55_2818()}, RNode{67463, 67504, t55_2819(), t55_2820()}}}}

def t55_2822() -> RT:
  RNode{67680, 67702, RNode{67647, 67669, RTip{}, RTip{}}, RNode{67712, 67742, RTip{}, RNode{67808, 67826, RTip{}, RTip{}}}}

def t55_2823() -> RT:
  RNode{67872, 67897, RNode{67840, 67861, RTip{}, RTip{}}, RNode{67968, 68023, RTip{}, RNode{68030, 68031, RTip{}, RTip{}}}}

def t55_2824() -> RT:
  RNode{68117, 68119, RNode{68112, 68115, RTip{}, RTip{}}, RNode{68121, 68149, RTip{}, RNode{68192, 68220, RTip{}, RTip{}}}}

def t55_2825() -> RT:
  RNode{68352, 68405, RNode{68288, 68295, RTip{}, RNode{68297, 68324, RTip{}, RTip{}}}, RNode{68416, 68437, RTip{}, RNode{68448, 68466, RTip{}, RTip{}}}}

def t55_2826() -> RT:
  RNode{68736, 68786, RNode{68608, 68680, RTip{}, RTip{}}, RNode{68800, 68850, RTip{}, RNode{68864, 68899, RTip{}, RTip{}}}}

def t55_2827() -> RT:
  RNode{69296, 69297, RNode{68975, 68997, RTip{}, RNode{69248, 69289, RTip{}, RTip{}}}, RNode{69314, 69316, RTip{}, RNode{69376, 69404, RTip{}, RTip{}}}}

def t55_2828() -> RT:
  RNode{69488, 69505, RNode{69424, 69445, RTip{}, RTip{}}, RNode{69552, 69572, RTip{}, RNode{69600, 69622, RTip{}, RTip{}}}}

def t55_2829() -> RT:
  RNode{69763, 69807, RNode{69745, 69746, RTip{}, RNode{69749, 69749, RTip{}, RTip{}}}, RNode{69840, 69864, RTip{}, RNode{69891, 69926, RTip{}, RTip{}}}}

def t55_2830() -> RT:
  RNode{69968, 70002, RNode{69959, 69959, RTip{}, RTip{}}, RNode{70006, 70006, RTip{}, RNode{70019, 70066, RTip{}, RTip{}}}}

def t55_2831() -> RT:
  RNode{70108, 70108, RNode{70106, 70106, RTip{}, RTip{}}, RNode{70144, 70161, RTip{}, RNode{70163, 70187, RTip{}, RTip{}}}}

def t55_2832() -> RT:
  RNode{70280, 70280, RNode{70272, 70278, RTip{}, RTip{}}, RNode{70282, 70285, RTip{}, RNode{70287, 70301, RTip{}, RTip{}}}}

def t55_2833() -> RT:
  RNode{70415, 70416, RNode{70320, 70366, RTip{}, RNode{70405, 70412, RTip{}, RTip{}}}, RNode{70419, 70440, RTip{}, RNode{70442, 70448, RTip{}, RTip{}}}}

def t55_2834() -> RT:
  RNode{70461, 70461, RNode{70453, 70457, RTip{}, RTip{}}, RNode{70480, 70480, RTip{}, RNode{70493, 70497, RTip{}, RTip{}}}}

def t55_2835() -> RT:
  RNode{70544, 70581, RNode{70539, 70539, RTip{}, RNode{70542, 70542, RTip{}, RTip{}}}, RNode{70583, 70583, RTip{}, RNode{70609, 70609, RTip{}, RTip{}}}}

def t55_2836() -> RT:
  RNode{70727, 70730, RNode{70656, 70708, RTip{}, RTip{}}, RNode{70751, 70753, RTip{}, RNode{70784, 70831, RTip{}, RTip{}}}}

def t55_2837() -> RT:
  RNode{71128, 71131, RNode{70855, 70855, RTip{}, RNode{71040, 71086, RTip{}, RTip{}}}, RNode{71168, 71215, RTip{}, RNode{71236, 71236, RTip{}, RTip{}}}}

def t55_2821() -> RT:
  RNode{69956, 69956, RNode{68480, 68497, RNode{68096, 68096, RNode{67828, 67829, t55_2822(), t55_2823()}, RNode{68224, 68252, t55_2824(), t55_2825()}}, RNode{69415, 69415, RNode{68938, 68965, t55_2826(), t55_2827()}, RNode{69635, 69687, t55_2828(), t55_2829()}}}, RNode{70450, 70451, RNode{70207, 70208, RNode{70081, 70084, t55_2830(), t55_2831()}, RNode{70303, 70312, t55_2832(), t55_2833()}}, RNode{70611, 70611, RNode{70528, 70537, t55_2834(), t55_2835()}, RNode{70852, 70853, t55_2836(), t55_2837()}}}}

def t55_2839() -> RT:
  RNode{71424, 71450, RNode{71352, 71352, RTip{}, RTip{}}, RNode{71488, 71494, RTip{}, RNode{71680, 71723, RTip{}, RTip{}}}}

def t55_2840() -> RT:
  RNode{71945, 71945, RNode{71935, 71942, RTip{}, RTip{}}, RNode{71948, 71955, RTip{}, RNode{71957, 71958, RTip{}, RTip{}}}}

def t55_2841() -> RT:
  RNode{72001, 72001, RNode{71999, 71999, RTip{}, RTip{}}, RNode{72096, 72103, RTip{}, RNode{72106, 72144, RTip{}, RTip{}}}}

def t55_2842() -> RT:
  RNode{72203, 72242, RNode{72163, 72163, RTip{}, RNode{72192, 72192, RTip{}, RTip{}}}, RNode{72250, 72250, RTip{}, RNode{72272, 72272, RTip{}, RTip{}}}}

def t55_2843() -> RT:
  RNode{72368, 72440, RNode{72349, 72349, RTip{}, RTip{}}, RNode{72640, 72672, RTip{}, RNode{72704, 72712, RTip{}, RTip{}}}}

def t55_2844() -> RT:
  RNode{72960, 72966, RNode{72768, 72768, RTip{}, RNode{72818, 72847, RTip{}, RTip{}}}, RNode{72968, 72969, RTip{}, RNode{72971, 73008, RTip{}, RTip{}}}}

def t55_2845() -> RT:
  RNode{73063, 73064, RNode{73056, 73061, RTip{}, RTip{}}, RNode{73066, 73097, RTip{}, RNode{73112, 73112, RTip{}, RTip{}}}}

def t55_2846() -> RT:
  RNode{73490, 73523, RNode{73474, 73474, RTip{}, RNode{73476, 73488, RTip{}, RTip{}}}, RNode{73648, 73648, RTip{}, RNode{73728, 74649, RTip{}, RTip{}}}}

def t55_2847() -> RT:
  RNode{77712, 77808, RNode{74880, 75075, RTip{}, RTip{}}, RNode{77824, 78895, RTip{}, RNode{78913, 78918, RTip{}, RTip{}}}}

def t55_2848() -> RT:
  RNode{90368, 90397, RNode{82944, 83526, RTip{}, RTip{}}, RNode{92160, 92728, RTip{}, RNode{92736, 92766, RTip{}, RTip{}}}}

def t55_2849() -> RT:
  RNode{92928, 92975, RNode{92880, 92909, RTip{}, RTip{}}, RNode{92992, 92995, RTip{}, RNode{93027, 93047, RTip{}, RTip{}}}}

def t55_2850() -> RT:
  RNode{93952, 94026, RNode{93504, 93548, RTip{}, RNode{93760, 93823, RTip{}, RTip{}}}, RNode{94032, 94032, RTip{}, RNode{94099, 94111, RTip{}, RTip{}}}}

def t55_2851() -> RT:
  RNode{94208, 100343, RNode{94179, 94179, RTip{}, RTip{}}, RNode{100352, 101589, RTip{}, RNode{101631, 101640, RTip{}, RTip{}}}}

def t55_2852() -> RT:
  RNode{110592, 110882, RNode{110581, 110587, RTip{}, RNode{110589, 110590, RTip{}, RTip{}}}, RNode{110898, 110898, RTip{}, RNode{110928, 110930, RTip{}, RTip{}}}}

def t55_2853() -> RT:
  RNode{110960, 111355, RNode{110948, 110951, RTip{}, RTip{}}, RNode{113664, 113770, RTip{}, RNode{113776, 113788, RTip{}, RTip{}}}}

def t55_2854() -> RT:
  RNode{119894, 119964, RNode{113808, 113817, RTip{}, RNode{119808, 119892, RTip{}, RTip{}}}, RNode{119966, 119967, RTip{}, RNode{119970, 119970, RTip{}, RTip{}}}}

def t55_2838() -> RT:
  RNode{74752, 74862, RNode{72284, 72329, RNode{71960, 71983, RNode{71840, 71903, t55_2839(), t55_2840()}, RNode{72161, 72161, t55_2841(), t55_2842()}}, RNode{73030, 73030, RNode{72714, 72750, t55_2843(), t55_2844()}, RNode{73440, 73458, t55_2845(), t55_2846()}}}, RNode{94176, 94177, RNode{92784, 92862, RNode{78944, 82938, t55_2847(), t55_2848()}, RNode{93053, 93071, t55_2849(), t55_2850()}}, RNode{110933, 110933, RNode{110576, 110579, t55_2851(), t55_2852()}, RNode{113792, 113800, t55_2853(), t55_2854()}}}}

def t55_2856() -> RT:
  RNode{119982, 119993, RNode{119977, 119980, RTip{}, RTip{}}, RNode{119995, 119995, RTip{}, RNode{119997, 120003, RTip{}, RTip{}}}}

def t55_2857() -> RT:
  RNode{120077, 120084, RNode{120071, 120074, RTip{}, RTip{}}, RNode{120086, 120092, RTip{}, RNode{120094, 120121, RTip{}, RTip{}}}}

def t55_2858() -> RT:
  RNode{120134, 120134, RNode{120128, 120132, RTip{}, RTip{}}, RNode{120138, 120144, RTip{}, RNode{120146, 120485, RTip{}, RTip{}}}}

def t55_2859() -> RT:
  RNode{120572, 120596, RNode{120514, 120538, RTip{}, RNode{120540, 120570, RTip{}, RTip{}}}, RNode{120598, 120628, RTip{}, RNode{120630, 120654, RTip{}, RTip{}}}}

def t55_2860() -> RT:
  RNode{120714, 120744, RNode{120688, 120712, RTip{}, RTip{}}, RNode{120746, 120770, RTip{}, RNode{120772, 120779, RTip{}, RTip{}}}}

def t55_2861() -> RT:
  RNode{123136, 123180, RNode{122661, 122666, RTip{}, RNode{122928, 122989, RTip{}, RTip{}}}, RNode{123191, 123197, RTip{}, RNode{123214, 123214, RTip{}, RTip{}}}}

def t55_2862() -> RT:
  RNode{124112, 124139, RNode{123584, 123627, RTip{}, RTip{}}, RNode{124368, 124397, RTip{}, RNode{124400, 124400, RTip{}, RTip{}}}}

def t55_2863() -> RT:
  RNode{124912, 124926, RNode{124904, 124907, RTip{}, RNode{124909, 124910, RTip{}, RTip{}}}, RNode{124928, 125124, RTip{}, RNode{125184, 125251, RTip{}, RTip{}}}}

def t55_2864() -> RT:
  RNode{126469, 126495, RNode{126464, 126467, RTip{}, RTip{}}, RNode{126497, 126498, RTip{}, RNode{126500, 126500, RTip{}, RTip{}}}}

def t55_2865() -> RT:
  RNode{126516, 126519, RNode{126505, 126514, RTip{}, RTip{}}, RNode{126521, 126521, RTip{}, RNode{126523, 126523, RTip{}, RTip{}}}}

def t55_2866() -> RT:
  RNode{126537, 126537, RNode{126535, 126535, RTip{}, RTip{}}, RNode{126539, 126539, RTip{}, RNode{126541, 126543, RTip{}, RTip{}}}}

def t55_2867() -> RT:
  RNode{126553, 126553, RNode{126548, 126548, RTip{}, RNode{126551, 126551, RTip{}, RTip{}}}, RNode{126555, 126555, RTip{}, RNode{126557, 126557, RTip{}, RTip{}}}}

def t55_2868() -> RT:
  RNode{126564, 126564, RNode{126561, 126562, RTip{}, RTip{}}, RNode{126567, 126570, RTip{}, RNode{126572, 126578, RTip{}, RTip{}}}}

def t55_2869() -> RT:
  RNode{126592, 126601, RNode{126585, 126588, RTip{}, RNode{126590, 126590, RTip{}, RTip{}}}, RNode{126603, 126619, RTip{}, RNode{126625, 126627, RTip{}, RTip{}}}}

def t55_2870() -> RT:
  RNode{131072, 173791, RNode{126635, 126651, RTip{}, RTip{}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t55_2871() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}}

def t55_2855() -> RT:
  RNode{125259, 125259, RNode{120656, 120686, RNode{120123, 120126, RNode{120005, 120069, t55_2856(), t55_2857()}, RNode{120488, 120512, t55_2858(), t55_2859()}}, RNode{123536, 123565, RNode{122624, 122654, t55_2860(), t55_2861()}, RNode{124896, 124902, t55_2862(), t55_2863()}}}, RNode{126559, 126559, RNode{126530, 126530, RNode{126503, 126503, t55_2864(), t55_2865()}, RNode{126545, 126546, t55_2866(), t55_2867()}}, RNode{126629, 126633, RNode{126580, 126583, t55_2868(), t55_2869()}, RNode{178208, 183969, t55_2870(), t55_2871()}}}}

def t55() -> RT:
  RNode{43762, 43764, RNode{4301, 4301, RNode{2741, 2745, t55_2736(), t55_2753()}, RNode{8455, 8455, t55_2770(), t55_2787()}}, RNode{71296, 71338, RNode{67644, 67644, t55_2804(), t55_2821()}, RNode{119973, 119974, t55_2838(), t55_2855()}}}

def t55ia() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def t55na() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def up_55(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t55(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t55(), False{}, t55ia(), RTip{}}
        case True{}:
          UP{t55(), True{}, t55na(), RTip{}}

# \p{XID_Continue}: 800 ranges
def t56_2873() -> RT:
  RNode{95, 95, RNode{48, 57, RTip{}, RNode{65, 90, RTip{}, RTip{}}}, RNode{97, 122, RTip{}, RNode{170, 170, RTip{}, RTip{}}}}

def t56_2874() -> RT:
  RNode{192, 214, RNode{183, 183, RTip{}, RNode{186, 186, RTip{}, RTip{}}}, RNode{216, 246, RTip{}, RNode{248, 705, RTip{}, RTip{}}}}

def t56_2875() -> RT:
  RNode{750, 750, RNode{736, 740, RTip{}, RNode{748, 748, RTip{}, RTip{}}}, RNode{768, 884, RTip{}, RNode{886, 887, RTip{}, RTip{}}}}

def t56_2876() -> RT:
  RNode{908, 908, RNode{895, 895, RTip{}, RNode{902, 906, RTip{}, RTip{}}}, RNode{931, 1013, RNode{910, 929, RTip{}, RTip{}}, RNode{1015, 1153, RTip{}, RTip{}}}}

def t56_2877() -> RT:
  RNode{1369, 1369, RNode{1162, 1327, RTip{}, RNode{1329, 1366, RTip{}, RTip{}}}, RNode{1376, 1416, RTip{}, RNode{1425, 1469, RTip{}, RTip{}}}}

def t56_2878() -> RT:
  RNode{1479, 1479, RNode{1473, 1474, RTip{}, RNode{1476, 1477, RTip{}, RTip{}}}, RNode{1488, 1514, RTip{}, RNode{1519, 1522, RTip{}, RTip{}}}}

def t56_2879() -> RT:
  RNode{1749, 1756, RNode{1568, 1641, RTip{}, RNode{1646, 1747, RTip{}, RTip{}}}, RNode{1759, 1768, RTip{}, RNode{1770, 1788, RTip{}, RTip{}}}}

def t56_2880() -> RT:
  RNode{1984, 2037, RNode{1808, 1866, RTip{}, RNode{1869, 1969, RTip{}, RTip{}}}, RNode{2045, 2045, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2048, 2093, RTip{}, RTip{}}}}

def t56_2881() -> RT:
  RNode{2185, 2190, RNode{2144, 2154, RTip{}, RNode{2160, 2183, RTip{}, RTip{}}}, RNode{2199, 2273, RTip{}, RNode{2275, 2403, RTip{}, RTip{}}}}

def t56_2882() -> RT:
  RNode{2447, 2448, RNode{2417, 2435, RTip{}, RNode{2437, 2444, RTip{}, RTip{}}}, RNode{2451, 2472, RTip{}, RNode{2474, 2480, RTip{}, RTip{}}}}

def t56_2883() -> RT:
  RNode{2503, 2504, RNode{2486, 2489, RTip{}, RNode{2492, 2500, RTip{}, RTip{}}}, RNode{2507, 2510, RTip{}, RNode{2519, 2519, RTip{}, RTip{}}}}

def t56_2884() -> RT:
  RNode{2556, 2556, RNode{2527, 2531, RTip{}, RNode{2534, 2545, RTip{}, RTip{}}}, RNode{2561, 2563, RNode{2558, 2558, RTip{}, RTip{}}, RNode{2565, 2570, RTip{}, RTip{}}}}

def t56_2885() -> RT:
  RNode{2610, 2611, RNode{2579, 2600, RTip{}, RNode{2602, 2608, RTip{}, RTip{}}}, RNode{2613, 2614, RTip{}, RNode{2616, 2617, RTip{}, RTip{}}}}

def t56_2886() -> RT:
  RNode{2635, 2637, RNode{2622, 2626, RTip{}, RNode{2631, 2632, RTip{}, RTip{}}}, RNode{2641, 2641, RTip{}, RNode{2649, 2652, RTip{}, RTip{}}}}

def t56_2887() -> RT:
  RNode{2693, 2701, RNode{2662, 2677, RTip{}, RNode{2689, 2691, RTip{}, RTip{}}}, RNode{2703, 2705, RTip{}, RNode{2707, 2728, RTip{}, RTip{}}}}

def t56_2888() -> RT:
  RNode{2748, 2757, RNode{2738, 2739, RTip{}, RNode{2741, 2745, RTip{}, RTip{}}}, RNode{2763, 2765, RNode{2759, 2761, RTip{}, RTip{}}, RNode{2768, 2768, RTip{}, RTip{}}}}

def t56_2872() -> RT:
  RNode{2112, 2139, RNode{1155, 1159, RNode{710, 721, RNode{181, 181, t56_2873(), t56_2874()}, RNode{891, 893, t56_2875(), t56_2876()}}, RNode{1552, 1562, RNode{1471, 1471, t56_2877(), t56_2878()}, RNode{1791, 1791, t56_2879(), t56_2880()}}}, RNode{2575, 2576, RNode{2482, 2482, RNode{2406, 2415, t56_2881(), t56_2882()}, RNode{2524, 2525, t56_2883(), t56_2884()}}, RNode{2654, 2654, RNode{2620, 2620, t56_2885(), t56_2886()}, RNode{2730, 2736, t56_2887(), t56_2888()}}}}

def t56_2890() -> RT:
  RNode{2817, 2819, RNode{2790, 2799, RTip{}, RNode{2809, 2815, RTip{}, RTip{}}}, RNode{2821, 2828, RTip{}, RNode{2831, 2832, RTip{}, RTip{}}}}

def t56_2891() -> RT:
  RNode{2869, 2873, RNode{2858, 2864, RTip{}, RNode{2866, 2867, RTip{}, RTip{}}}, RNode{2876, 2884, RTip{}, RNode{2887, 2888, RTip{}, RTip{}}}}

def t56_2892() -> RT:
  RNode{2911, 2915, RNode{2901, 2903, RTip{}, RNode{2908, 2909, RTip{}, RTip{}}}, RNode{2918, 2927, RTip{}, RNode{2929, 2929, RTip{}, RTip{}}}}

def t56_2893() -> RT:
  RNode{2962, 2965, RNode{2949, 2954, RTip{}, RNode{2958, 2960, RTip{}, RTip{}}}, RNode{2972, 2972, RNode{2969, 2970, RTip{}, RTip{}}, RNode{2974, 2975, RTip{}, RTip{}}}}

def t56_2894() -> RT:
  RNode{3006, 3010, RNode{2984, 2986, RTip{}, RNode{2990, 3001, RTip{}, RTip{}}}, RNode{3014, 3016, RTip{}, RNode{3018, 3021, RTip{}, RTip{}}}}

def t56_2895() -> RT:
  RNode{3072, 3084, RNode{3031, 3031, RTip{}, RNode{3046, 3055, RTip{}, RTip{}}}, RNode{3086, 3088, RTip{}, RNode{3090, 3112, RTip{}, RTip{}}}}

def t56_2896() -> RT:
  RNode{3146, 3149, RNode{3132, 3140, RTip{}, RNode{3142, 3144, RTip{}, RTip{}}}, RNode{3157, 3158, RTip{}, RNode{3160, 3162, RTip{}, RTip{}}}}

def t56_2897() -> RT:
  RNode{3200, 3203, RNode{3168, 3171, RTip{}, RNode{3174, 3183, RTip{}, RTip{}}}, RNode{3214, 3216, RNode{3205, 3212, RTip{}, RTip{}}, RNode{3218, 3240, RTip{}, RTip{}}}}

def t56_2898() -> RT:
  RNode{3270, 3272, RNode{3253, 3257, RTip{}, RNode{3260, 3268, RTip{}, RTip{}}}, RNode{3274, 3277, RTip{}, RNode{3285, 3286, RTip{}, RTip{}}}}

def t56_2899() -> RT:
  RNode{3313, 3315, RNode{3296, 3299, RTip{}, RNode{3302, 3311, RTip{}, RTip{}}}, RNode{3328, 3340, RTip{}, RNode{3342, 3344, RTip{}, RTip{}}}}

def t56_2900() -> RT:
  RNode{3412, 3415, RNode{3398, 3400, RTip{}, RNode{3402, 3406, RTip{}, RTip{}}}, RNode{3423, 3427, RTip{}, RNode{3430, 3439, RTip{}, RTip{}}}}

def t56_2901() -> RT:
  RNode{3482, 3505, RNode{3457, 3459, RTip{}, RNode{3461, 3478, RTip{}, RTip{}}}, RNode{3517, 3517, RNode{3507, 3515, RTip{}, RTip{}}, RNode{3520, 3526, RTip{}, RTip{}}}}

def t56_2902() -> RT:
  RNode{3544, 3551, RNode{3535, 3540, RTip{}, RNode{3542, 3542, RTip{}, RTip{}}}, RNode{3558, 3567, RTip{}, RNode{3570, 3571, RTip{}, RTip{}}}}

def t56_2903() -> RT:
  RNode{3713, 3714, RNode{3648, 3662, RTip{}, RNode{3664, 3673, RTip{}, RTip{}}}, RNode{3716, 3716, RTip{}, RNode{3718, 3722, RTip{}, RTip{}}}}

def t56_2904() -> RT:
  RNode{3776, 3780, RNode{3749, 3749, RTip{}, RNode{3751, 3773, RTip{}, RTip{}}}, RNode{3782, 3782, RTip{}, RNode{3784, 3790, RTip{}, RTip{}}}}

def t56_2905() -> RT:
  RNode{3864, 3865, RNode{3804, 3807, RTip{}, RNode{3840, 3840, RTip{}, RTip{}}}, RNode{3893, 3893, RNode{3872, 3881, RTip{}, RTip{}}, RNode{3895, 3895, RTip{}, RTip{}}}}

def t56_2889() -> RT:
  RNode{3242, 3251, RNode{2979, 2980, RNode{2891, 2893, RNode{2835, 2856, t56_2890(), t56_2891()}, RNode{2946, 2947, t56_2892(), t56_2893()}}, RNode{3114, 3129, RNode{3024, 3024, t56_2894(), t56_2895()}, RNode{3165, 3165, t56_2896(), t56_2897()}}}, RNode{3530, 3530, RNode{3346, 3396, RNode{3293, 3294, t56_2898(), t56_2899()}, RNode{3450, 3455, t56_2900(), t56_2901()}}, RNode{3724, 3747, RNode{3585, 3642, t56_2902(), t56_2903()}, RNode{3792, 3801, t56_2904(), t56_2905()}}}}

def t56_2907() -> RT:
  RNode{3953, 3972, RNode{3902, 3911, RTip{}, RNode{3913, 3948, RTip{}, RTip{}}}, RNode{3974, 3991, RTip{}, RNode{3993, 4028, RTip{}, RTip{}}}}

def t56_2908() -> RT:
  RNode{4256, 4293, RNode{4096, 4169, RTip{}, RNode{4176, 4253, RTip{}, RTip{}}}, RNode{4295, 4295, RTip{}, RNode{4301, 4301, RTip{}, RTip{}}}}

def t56_2909() -> RT:
  RNode{4688, 4694, RNode{4348, 4680, RTip{}, RNode{4682, 4685, RTip{}, RTip{}}}, RNode{4696, 4696, RTip{}, RNode{4698, 4701, RTip{}, RTip{}}}}

def t56_2910() -> RT:
  RNode{4786, 4789, RNode{4746, 4749, RTip{}, RNode{4752, 4784, RTip{}, RTip{}}}, RNode{4800, 4800, RNode{4792, 4798, RTip{}, RTip{}}, RNode{4802, 4805, RTip{}, RTip{}}}}

def t56_2911() -> RT:
  RNode{4888, 4954, RNode{4824, 4880, RTip{}, RNode{4882, 4885, RTip{}, RTip{}}}, RNode{4957, 4959, RTip{}, RNode{4969, 4977, RTip{}, RTip{}}}}

def t56_2912() -> RT:
  RNode{5121, 5740, RNode{5024, 5109, RTip{}, RNode{5112, 5117, RTip{}, RTip{}}}, RNode{5743, 5759, RTip{}, RNode{5761, 5786, RTip{}, RTip{}}}}

def t56_2913() -> RT:
  RNode{5919, 5940, RNode{5870, 5880, RTip{}, RNode{5888, 5909, RTip{}, RTip{}}}, RNode{5952, 5971, RTip{}, RNode{5984, 5996, RTip{}, RTip{}}}}

def t56_2914() -> RT:
  RNode{6103, 6103, RNode{6002, 6003, RTip{}, RNode{6016, 6099, RTip{}, RTip{}}}, RNode{6112, 6121, RNode{6108, 6109, RTip{}, RTip{}}, RNode{6155, 6157, RTip{}, RTip{}}}}

def t56_2915() -> RT:
  RNode{6320, 6389, RNode{6176, 6264, RTip{}, RNode{6272, 6314, RTip{}, RTip{}}}, RNode{6400, 6430, RTip{}, RNode{6432, 6443, RTip{}, RTip{}}}}

def t56_2916() -> RT:
  RNode{6528, 6571, RNode{6470, 6509, RTip{}, RNode{6512, 6516, RTip{}, RTip{}}}, RNode{6576, 6601, RTip{}, RNode{6608, 6618, RTip{}, RTip{}}}}

def t56_2917() -> RT:
  RNode{6783, 6793, RNode{6688, 6750, RTip{}, RNode{6752, 6780, RTip{}, RTip{}}}, RNode{6800, 6809, RTip{}, RNode{6823, 6823, RTip{}, RTip{}}}}

def t56_2918() -> RT:
  RNode{6992, 7001, RNode{6847, 6862, RTip{}, RNode{6912, 6988, RTip{}, RTip{}}}, RNode{7040, 7155, RNode{7019, 7027, RTip{}, RTip{}}, RNode{7168, 7223, RTip{}, RTip{}}}}

def t56_2919() -> RT:
  RNode{7312, 7354, RNode{7245, 7293, RTip{}, RNode{7296, 7306, RTip{}, RTip{}}}, RNode{7357, 7359, RTip{}, RNode{7376, 7378, RTip{}, RTip{}}}}

def t56_2920() -> RT:
  RNode{7968, 8005, RNode{7424, 7957, RTip{}, RNode{7960, 7965, RTip{}, RTip{}}}, RNode{8008, 8013, RTip{}, RNode{8016, 8023, RTip{}, RTip{}}}}

def t56_2921() -> RT:
  RNode{8031, 8061, RNode{8027, 8027, RTip{}, RNode{8029, 8029, RTip{}, RTip{}}}, RNode{8064, 8116, RTip{}, RNode{8118, 8124, RTip{}, RTip{}}}}

def t56_2922() -> RT:
  RNode{8144, 8147, RNode{8130, 8132, RTip{}, RNode{8134, 8140, RTip{}, RTip{}}}, RNode{8160, 8172, RNode{8150, 8155, RTip{}, RTip{}}, RNode{8178, 8180, RTip{}, RTip{}}}}

def t56_2906() -> RT:
  RNode{6159, 6169, RNode{4808, 4822, RNode{4304, 4346, RNode{4038, 4038, t56_2907(), t56_2908()}, RNode{4704, 4744, t56_2909(), t56_2910()}}, RNode{5792, 5866, RNode{4992, 5007, t56_2911(), t56_2912()}, RNode{5998, 6000, t56_2913(), t56_2914()}}}, RNode{7232, 7241, RNode{6656, 6683, RNode{6448, 6459, t56_2915(), t56_2916()}, RNode{6832, 6845, t56_2917(), t56_2918()}}, RNode{8025, 8025, RNode{7380, 7418, t56_2919(), t56_2920()}, RNode{8126, 8126, t56_2921(), t56_2922()}}}}

def t56_2924() -> RT:
  RNode{8276, 8276, RNode{8204, 8205, RTip{}, RNode{8255, 8256, RTip{}, RTip{}}}, RNode{8305, 8305, RTip{}, RNode{8319, 8319, RTip{}, RTip{}}}}

def t56_2925() -> RT:
  RNode{8421, 8432, RNode{8400, 8412, RTip{}, RNode{8417, 8417, RTip{}, RTip{}}}, RNode{8450, 8450, RTip{}, RNode{8455, 8455, RTip{}, RTip{}}}}

def t56_2926() -> RT:
  RNode{8484, 8484, RNode{8469, 8469, RTip{}, RNode{8472, 8477, RTip{}, RTip{}}}, RNode{8486, 8486, RTip{}, RNode{8488, 8488, RTip{}, RTip{}}}}

def t56_2927() -> RT:
  RNode{8526, 8526, RNode{8508, 8511, RTip{}, RNode{8517, 8521, RTip{}, RTip{}}}, RNode{11264, 11492, RNode{8544, 8584, RTip{}, RTip{}}, RNode{11499, 11507, RTip{}, RTip{}}}}

def t56_2928() -> RT:
  RNode{11568, 11623, RNode{11559, 11559, RTip{}, RNode{11565, 11565, RTip{}, RTip{}}}, RNode{11631, 11631, RTip{}, RNode{11647, 11670, RTip{}, RTip{}}}}

def t56_2929() -> RT:
  RNode{11704, 11710, RNode{11688, 11694, RTip{}, RNode{11696, 11702, RTip{}, RTip{}}}, RNode{11712, 11718, RTip{}, RNode{11720, 11726, RTip{}, RTip{}}}}

def t56_2930() -> RT:
  RNode{12293, 12295, RNode{11736, 11742, RTip{}, RNode{11744, 11775, RTip{}, RTip{}}}, RNode{12321, 12335, RTip{}, RNode{12337, 12341, RTip{}, RTip{}}}}

def t56_2931() -> RT:
  RNode{12445, 12447, RNode{12353, 12438, RTip{}, RNode{12441, 12442, RTip{}, RTip{}}}, RNode{12549, 12591, RNode{12449, 12543, RTip{}, RTip{}}, RNode{12593, 12686, RTip{}, RTip{}}}}

def t56_2932() -> RT:
  RNode{19968, 42124, RNode{12784, 12799, RTip{}, RNode{13312, 19903, RTip{}, RTip{}}}, RNode{42192, 42237, RTip{}, RNode{42240, 42508, RTip{}, RTip{}}}}

def t56_2933() -> RT:
  RNode{42623, 42737, RNode{42560, 42607, RTip{}, RNode{42612, 42621, RTip{}, RTip{}}}, RNode{42775, 42783, RTip{}, RNode{42786, 42888, RTip{}, RTip{}}}}

def t56_2934() -> RT:
  RNode{42965, 42972, RNode{42960, 42961, RTip{}, RNode{42963, 42963, RTip{}, RTip{}}}, RNode{42994, 43047, RTip{}, RNode{43052, 43052, RTip{}, RTip{}}}}

def t56_2935() -> RT:
  RNode{43232, 43255, RNode{43136, 43205, RTip{}, RNode{43216, 43225, RTip{}, RTip{}}}, RNode{43261, 43309, RNode{43259, 43259, RTip{}, RTip{}}, RNode{43312, 43347, RTip{}, RTip{}}}}

def t56_2936() -> RT:
  RNode{43488, 43518, RNode{43392, 43456, RTip{}, RNode{43471, 43481, RTip{}, RTip{}}}, RNode{43520, 43574, RTip{}, RNode{43584, 43597, RTip{}, RTip{}}}}

def t56_2937() -> RT:
  RNode{43739, 43741, RNode{43616, 43638, RTip{}, RNode{43642, 43714, RTip{}, RTip{}}}, RNode{43744, 43759, RTip{}, RNode{43762, 43766, RTip{}, RTip{}}}}

def t56_2938() -> RT:
  RNode{43808, 43814, RNode{43785, 43790, RTip{}, RNode{43793, 43798, RTip{}, RTip{}}}, RNode{43816, 43822, RTip{}, RNode{43824, 43866, RTip{}, RTip{}}}}

def t56_2939() -> RT:
  RNode{44016, 44025, RNode{43888, 44010, RTip{}, RNode{44012, 44013, RTip{}, RTip{}}}, RNode{55216, 55238, RNode{44032, 55203, RTip{}, RTip{}}, RNode{55243, 55291, RTip{}, RTip{}}}}

def t56_2923() -> RT:
  RNode{12704, 12735, RNode{11520, 11557, RNode{8458, 8467, RNode{8336, 8348, t56_2924(), t56_2925()}, RNode{8490, 8505, t56_2926(), t56_2927()}}, RNode{11728, 11734, RNode{11680, 11686, t56_2928(), t56_2929()}, RNode{12344, 12348, t56_2930(), t56_2931()}}}, RNode{43360, 43388, RNode{42891, 42957, RNode{42512, 42539, t56_2932(), t56_2933()}, RNode{43072, 43123, t56_2934(), t56_2935()}}, RNode{43777, 43782, RNode{43600, 43609, t56_2936(), t56_2937()}, RNode{43868, 43881, t56_2938(), t56_2939()}}}}

def t56_2941() -> RT:
  RNode{64275, 64279, RNode{64112, 64217, RTip{}, RNode{64256, 64262, RTip{}, RTip{}}}, RNode{64285, 64296, RTip{}, RNode{64298, 64310, RTip{}, RTip{}}}}

def t56_2942() -> RT:
  RNode{64323, 64324, RNode{64318, 64318, RTip{}, RNode{64320, 64321, RTip{}, RTip{}}}, RNode{64326, 64433, RTip{}, RNode{64467, 64605, RTip{}, RTip{}}}}

def t56_2943() -> RT:
  RNode{65008, 65017, RNode{64848, 64911, RTip{}, RNode{64914, 64967, RTip{}, RTip{}}}, RNode{65024, 65039, RTip{}, RNode{65056, 65071, RTip{}, RTip{}}}}

def t56_2944() -> RT:
  RNode{65139, 65139, RNode{65101, 65103, RTip{}, RNode{65137, 65137, RTip{}, RTip{}}}, RNode{65145, 65145, RNode{65143, 65143, RTip{}, RTip{}}, RNode{65147, 65147, RTip{}, RTip{}}}}

def t56_2945() -> RT:
  RNode{65313, 65338, RNode{65151, 65276, RTip{}, RNode{65296, 65305, RTip{}, RTip{}}}, RNode{65343, 65343, RTip{}, RNode{65345, 65370, RTip{}, RTip{}}}}

def t56_2946() -> RT:
  RNode{65490, 65495, RNode{65474, 65479, RTip{}, RNode{65482, 65487, RTip{}, RTip{}}}, RNode{65498, 65500, RTip{}, RNode{65536, 65547, RTip{}, RTip{}}}}

def t56_2947() -> RT:
  RNode{65599, 65613, RNode{65576, 65594, RTip{}, RNode{65596, 65597, RTip{}, RTip{}}}, RNode{65616, 65629, RTip{}, RNode{65664, 65786, RTip{}, RTip{}}}}

def t56_2948() -> RT:
  RNode{66208, 66256, RNode{66045, 66045, RTip{}, RNode{66176, 66204, RTip{}, RTip{}}}, RNode{66304, 66335, RNode{66272, 66272, RTip{}, RTip{}}, RNode{66349, 66378, RTip{}, RTip{}}}}

def t56_2949() -> RT:
  RNode{66504, 66511, RNode{66432, 66461, RTip{}, RNode{66464, 66499, RTip{}, RTip{}}}, RNode{66513, 66517, RTip{}, RNode{66560, 66717, RTip{}, RTip{}}}}

def t56_2950() -> RT:
  RNode{66816, 66855, RNode{66736, 66771, RTip{}, RNode{66776, 66811, RTip{}, RTip{}}}, RNode{66864, 66915, RTip{}, RNode{66928, 66938, RTip{}, RTip{}}}}

def t56_2951() -> RT:
  RNode{66967, 66977, RNode{66956, 66962, RTip{}, RNode{66964, 66965, RTip{}, RTip{}}}, RNode{66979, 66993, RTip{}, RNode{66995, 67001, RTip{}, RTip{}}}}

def t56_2952() -> RT:
  RNode{67392, 67413, RNode{67008, 67059, RTip{}, RNode{67072, 67382, RTip{}, RTip{}}}, RNode{67456, 67461, RNode{67424, 67431, RTip{}, RTip{}}, RNode{67463, 67504, RTip{}, RTip{}}}}

def t56_2953() -> RT:
  RNode{67594, 67637, RNode{67584, 67589, RTip{}, RNode{67592, 67592, RTip{}, RTip{}}}, RNode{67639, 67640, RTip{}, RNode{67644, 67644, RTip{}, RTip{}}}}

def t56_2954() -> RT:
  RNode{67808, 67826, RNode{67680, 67702, RTip{}, RNode{67712, 67742, RTip{}, RTip{}}}, RNode{67828, 67829, RTip{}, RNode{67840, 67861, RTip{}, RTip{}}}}

def t56_2955() -> RT:
  RNode{68096, 68099, RNode{67968, 68023, RTip{}, RNode{68030, 68031, RTip{}, RTip{}}}, RNode{68101, 68102, RTip{}, RNode{68108, 68115, RTip{}, RTip{}}}}

def t56_2956() -> RT:
  RNode{68159, 68159, RNode{68121, 68149, RTip{}, RNode{68152, 68154, RTip{}, RTip{}}}, RNode{68224, 68252, RNode{68192, 68220, RTip{}, RTip{}}, RNode{68288, 68295, RTip{}, RTip{}}}}

def t56_2940() -> RT:
  RNode{66384, 66426, RNode{65149, 65149, RNode{64612, 64829, RNode{64312, 64316, t56_2941(), t56_2942()}, RNode{65075, 65076, t56_2943(), t56_2944()}}, RNode{65549, 65574, RNode{65381, 65470, t56_2945(), t56_2946()}, RNode{65856, 65908, t56_2947(), t56_2948()}}}, RNode{67506, 67514, RNode{66940, 66954, RNode{66720, 66729, t56_2949(), t56_2950()}, RNode{67003, 67004, t56_2951(), t56_2952()}}, RNode{67872, 67897, RNode{67647, 67669, t56_2953(), t56_2954()}, RNode{68117, 68119, t56_2955(), t56_2956()}}}}

def t56_2958() -> RT:
  RNode{68448, 68466, RNode{68352, 68405, RTip{}, RNode{68416, 68437, RTip{}, RTip{}}}, RNode{68480, 68497, RTip{}, RNode{68608, 68680, RTip{}, RTip{}}}}

def t56_2959() -> RT:
  RNode{68912, 68921, RNode{68800, 68850, RTip{}, RNode{68864, 68903, RTip{}, RTip{}}}, RNode{68928, 68965, RTip{}, RNode{68969, 68973, RTip{}, RTip{}}}}

def t56_2960() -> RT:
  RNode{69296, 69297, RNode{69248, 69289, RTip{}, RNode{69291, 69292, RTip{}, RTip{}}}, RNode{69314, 69316, RTip{}, RNode{69372, 69404, RTip{}, RTip{}}}}

def t56_2961() -> RT:
  RNode{69552, 69572, RNode{69424, 69456, RTip{}, RNode{69488, 69509, RTip{}, RTip{}}}, RNode{69632, 69702, RNode{69600, 69622, RTip{}, RTip{}}, RNode{69734, 69749, RTip{}, RTip{}}}}

def t56_2962() -> RT:
  RNode{69872, 69881, RNode{69826, 69826, RTip{}, RNode{69840, 69864, RTip{}, RTip{}}}, RNode{69888, 69940, RTip{}, RNode{69942, 69951, RTip{}, RTip{}}}}

def t56_2963() -> RT:
  RNode{70016, 70084, RNode{69968, 70003, RTip{}, RNode{70006, 70006, RTip{}, RTip{}}}, RNode{70089, 70092, RTip{}, RNode{70094, 70106, RTip{}, RTip{}}}}

def t56_2964() -> RT:
  RNode{70206, 70209, RNode{70144, 70161, RTip{}, RNode{70163, 70199, RTip{}, RTip{}}}, RNode{70272, 70278, RTip{}, RNode{70280, 70280, RTip{}, RTip{}}}}

def t56_2965() -> RT:
  RNode{70320, 70378, RNode{70287, 70301, RTip{}, RNode{70303, 70312, RTip{}, RTip{}}}, RNode{70400, 70403, RNode{70384, 70393, RTip{}, RTip{}}, RNode{70405, 70412, RTip{}, RTip{}}}}

def t56_2966() -> RT:
  RNode{70450, 70451, RNode{70419, 70440, RTip{}, RNode{70442, 70448, RTip{}, RTip{}}}, RNode{70453, 70457, RTip{}, RNode{70459, 70468, RTip{}, RTip{}}}}

def t56_2967() -> RT:
  RNode{70487, 70487, RNode{70475, 70477, RTip{}, RNode{70480, 70480, RTip{}, RTip{}}}, RNode{70493, 70499, RTip{}, RNode{70502, 70508, RTip{}, RTip{}}}}

def t56_2968() -> RT:
  RNode{70542, 70542, RNode{70528, 70537, RTip{}, RNode{70539, 70539, RTip{}, RTip{}}}, RNode{70544, 70581, RTip{}, RNode{70583, 70592, RTip{}, RTip{}}}}

def t56_2969() -> RT:
  RNode{70604, 70611, RNode{70597, 70597, RTip{}, RNode{70599, 70602, RTip{}, RTip{}}}, RNode{70656, 70730, RNode{70625, 70626, RTip{}, RTip{}}, RNode{70736, 70745, RTip{}, RTip{}}}}

def t56_2970() -> RT:
  RNode{70864, 70873, RNode{70784, 70853, RTip{}, RNode{70855, 70855, RTip{}, RTip{}}}, RNode{71040, 71093, RTip{}, RNode{71096, 71104, RTip{}, RTip{}}}}

def t56_2971() -> RT:
  RNode{71248, 71257, RNode{71168, 71232, RTip{}, RNode{71236, 71236, RTip{}, RTip{}}}, RNode{71296, 71352, RTip{}, RNode{71360, 71369, RTip{}, RTip{}}}}

def t56_2972() -> RT:
  RNode{71472, 71481, RNode{71424, 71450, RTip{}, RNode{71453, 71467, RTip{}, RTip{}}}, RNode{71488, 71494, RTip{}, RNode{71680, 71738, RTip{}, RTip{}}}}

def t56_2973() -> RT:
  RNode{71948, 71955, RNode{71935, 71942, RTip{}, RNode{71945, 71945, RTip{}, RTip{}}}, RNode{71960, 71989, RNode{71957, 71958, RTip{}, RTip{}}, RNode{71991, 71992, RTip{}, RTip{}}}}

def t56_2957() -> RT:
  RNode{70415, 70416, RNode{69759, 69818, RNode{68975, 68997, RNode{68736, 68786, t56_2958(), t56_2959()}, RNode{69415, 69415, t56_2960(), t56_2961()}}, RNode{70108, 70108, RNode{69956, 69959, t56_2962(), t56_2963()}, RNode{70282, 70285, t56_2964(), t56_2965()}}}, RNode{70750, 70753, RNode{70512, 70516, RNode{70471, 70472, t56_2966(), t56_2967()}, RNode{70594, 70594, t56_2968(), t56_2969()}}, RNode{71376, 71395, RNode{71128, 71133, t56_2970(), t56_2971()}, RNode{71840, 71913, t56_2972(), t56_2973()}}}}

def t56_2975() -> RT:
  RNode{72106, 72151, RNode{72016, 72025, RTip{}, RNode{72096, 72103, RTip{}, RTip{}}}, RNode{72154, 72161, RTip{}, RNode{72163, 72164, RTip{}, RTip{}}}}

def t56_2976() -> RT:
  RNode{72349, 72349, RNode{72263, 72263, RTip{}, RNode{72272, 72345, RTip{}, RTip{}}}, RNode{72368, 72440, RTip{}, RNode{72640, 72672, RTip{}, RTip{}}}}

def t56_2977() -> RT:
  RNode{72760, 72768, RNode{72704, 72712, RTip{}, RNode{72714, 72758, RTip{}, RTip{}}}, RNode{72784, 72793, RTip{}, RNode{72818, 72847, RTip{}, RTip{}}}}

def t56_2978() -> RT:
  RNode{72968, 72969, RNode{72873, 72886, RTip{}, RNode{72960, 72966, RTip{}, RTip{}}}, RNode{73018, 73018, RNode{72971, 73014, RTip{}, RTip{}}, RNode{73020, 73021, RTip{}, RTip{}}}}

def t56_2979() -> RT:
  RNode{73063, 73064, RNode{73040, 73049, RTip{}, RNode{73056, 73061, RTip{}, RTip{}}}, RNode{73066, 73102, RTip{}, RNode{73104, 73105, RTip{}, RTip{}}}}

def t56_2980() -> RT:
  RNode{73472, 73488, RNode{73120, 73129, RTip{}, RNode{73440, 73462, RTip{}, RTip{}}}, RNode{73490, 73530, RTip{}, RNode{73534, 73538, RTip{}, RTip{}}}}

def t56_2981() -> RT:
  RNode{74752, 74862, RNode{73648, 73648, RTip{}, RNode{73728, 74649, RTip{}, RTip{}}}, RNode{74880, 75075, RTip{}, RNode{77712, 77808, RTip{}, RTip{}}}}

def t56_2982() -> RT:
  RNode{82944, 83526, RNode{78912, 78933, RTip{}, RNode{78944, 82938, RTip{}, RTip{}}}, RNode{92160, 92728, RNode{90368, 90425, RTip{}, RTip{}}, RNode{92736, 92766, RTip{}, RTip{}}}}

def t56_2983() -> RT:
  RNode{92880, 92909, RNode{92784, 92862, RTip{}, RNode{92864, 92873, RTip{}, RTip{}}}, RNode{92912, 92916, RTip{}, RNode{92928, 92982, RTip{}, RTip{}}}}

def t56_2984() -> RT:
  RNode{93053, 93071, RNode{93008, 93017, RTip{}, RNode{93027, 93047, RTip{}, RTip{}}}, RNode{93504, 93548, RTip{}, RNode{93552, 93561, RTip{}, RTip{}}}}

def t56_2985() -> RT:
  RNode{94095, 94111, RNode{93952, 94026, RTip{}, RNode{94031, 94087, RTip{}, RTip{}}}, RNode{94176, 94177, RTip{}, RNode{94179, 94180, RTip{}, RTip{}}}}

def t56_2986() -> RT:
  RNode{101631, 101640, RNode{94208, 100343, RTip{}, RNode{100352, 101589, RTip{}, RTip{}}}, RNode{110581, 110587, RNode{110576, 110579, RTip{}, RTip{}}, RNode{110589, 110590, RTip{}, RTip{}}}}

def t56_2987() -> RT:
  RNode{110933, 110933, RNode{110898, 110898, RTip{}, RNode{110928, 110930, RTip{}, RTip{}}}, RNode{110948, 110951, RTip{}, RNode{110960, 111355, RTip{}, RTip{}}}}

def t56_2988() -> RT:
  RNode{113808, 113817, RNode{113776, 113788, RTip{}, RNode{113792, 113800, RTip{}, RTip{}}}, RNode{113821, 113822, RTip{}, RNode{118000, 118009, RTip{}, RTip{}}}}

def t56_2989() -> RT:
  RNode{119149, 119154, RNode{118576, 118598, RTip{}, RNode{119141, 119145, RTip{}, RTip{}}}, RNode{119163, 119170, RTip{}, RNode{119173, 119179, RTip{}, RTip{}}}}

def t56_2990() -> RT:
  RNode{119894, 119964, RNode{119362, 119364, RTip{}, RNode{119808, 119892, RTip{}, RTip{}}}, RNode{119970, 119970, RNode{119966, 119967, RTip{}, RTip{}}, RNode{119973, 119974, RTip{}, RTip{}}}}

def t56_2974() -> RT:
  RNode{92768, 92777, RNode{73023, 73031, RNode{72688, 72697, RNode{72192, 72254, t56_2975(), t56_2976()}, RNode{72850, 72871, t56_2977(), t56_2978()}}, RNode{73552, 73562, RNode{73107, 73112, t56_2979(), t56_2980()}, RNode{77824, 78895, t56_2981(), t56_2982()}}}, RNode{110592, 110882, RNode{93760, 93823, RNode{92992, 92995, t56_2983(), t56_2984()}, RNode{94192, 94193, t56_2985(), t56_2986()}}, RNode{118528, 118573, RNode{113664, 113770, t56_2987(), t56_2988()}, RNode{119210, 119213, t56_2989(), t56_2990()}}}}

def t56_2992() -> RT:
  RNode{119997, 120003, RNode{119982, 119993, RTip{}, RNode{119995, 119995, RTip{}, RTip{}}}, RNode{120005, 120069, RTip{}, RNode{120071, 120074, RTip{}, RTip{}}}}

def t56_2993() -> RT:
  RNode{120123, 120126, RNode{120086, 120092, RTip{}, RNode{120094, 120121, RTip{}, RTip{}}}, RNode{120128, 120132, RTip{}, RNode{120134, 120134, RTip{}, RTip{}}}}

def t56_2994() -> RT:
  RNode{120514, 120538, RNode{120146, 120485, RTip{}, RNode{120488, 120512, RTip{}, RTip{}}}, RNode{120540, 120570, RTip{}, RNode{120572, 120596, RTip{}, RTip{}}}}

def t56_2995() -> RT:
  RNode{120688, 120712, RNode{120630, 120654, RTip{}, RNode{120656, 120686, RTip{}, RTip{}}}, RNode{120746, 120770, RNode{120714, 120744, RTip{}, RTip{}}, RNode{120772, 120779, RTip{}, RTip{}}}}

def t56_2996() -> RT:
  RNode{121461, 121461, RNode{121344, 121398, RTip{}, RNode{121403, 121452, RTip{}, RTip{}}}, RNode{121476, 121476, RTip{}, RNode{121499, 121503, RTip{}, RTip{}}}}

def t56_2997() -> RT:
  RNode{122880, 122886, RNode{122624, 122654, RTip{}, RNode{122661, 122666, RTip{}, RTip{}}}, RNode{122888, 122904, RTip{}, RNode{122907, 122913, RTip{}, RTip{}}}}

def t56_2998() -> RT:
  RNode{123023, 123023, RNode{122918, 122922, RTip{}, RNode{122928, 122989, RTip{}, RTip{}}}, RNode{123136, 123180, RTip{}, RNode{123184, 123197, RTip{}, RTip{}}}}

def t56_2999() -> RT:
  RNode{123584, 123641, RNode{123214, 123214, RTip{}, RNode{123536, 123566, RTip{}, RTip{}}}, RNode{124368, 124410, RNode{124112, 124153, RTip{}, RTip{}}, RNode{124896, 124902, RTip{}, RTip{}}}}

def t56_3000() -> RT:
  RNode{124928, 125124, RNode{124909, 124910, RTip{}, RNode{124912, 124926, RTip{}, RTip{}}}, RNode{125136, 125142, RTip{}, RNode{125184, 125259, RTip{}, RTip{}}}}

def t56_3001() -> RT:
  RNode{126497, 126498, RNode{126464, 126467, RTip{}, RNode{126469, 126495, RTip{}, RTip{}}}, RNode{126500, 126500, RTip{}, RNode{126503, 126503, RTip{}, RTip{}}}}

def t56_3002() -> RT:
  RNode{126523, 126523, RNode{126516, 126519, RTip{}, RNode{126521, 126521, RTip{}, RTip{}}}, RNode{126530, 126530, RTip{}, RNode{126535, 126535, RTip{}, RTip{}}}}

def t56_3003() -> RT:
  RNode{126545, 126546, RNode{126539, 126539, RTip{}, RNode{126541, 126543, RTip{}, RTip{}}}, RNode{126551, 126551, RNode{126548, 126548, RTip{}, RTip{}}, RNode{126553, 126553, RTip{}, RTip{}}}}

def t56_3004() -> RT:
  RNode{126561, 126562, RNode{126557, 126557, RTip{}, RNode{126559, 126559, RTip{}, RTip{}}}, RNode{126564, 126564, RTip{}, RNode{126567, 126570, RTip{}, RTip{}}}}

def t56_3005() -> RT:
  RNode{126590, 126590, RNode{126580, 126583, RTip{}, RNode{126585, 126588, RTip{}, RTip{}}}, RNode{126603, 126619, RNode{126592, 126601, RTip{}, RTip{}}, RNode{126625, 126627, RTip{}, RTip{}}}}

def t56_3006() -> RT:
  RNode{131072, 173791, RNode{126635, 126651, RTip{}, RNode{130032, 130041, RTip{}, RTip{}}}, RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}}

def t56_3007() -> RT:
  RNode{194560, 195101, RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}, RNode{201552, 205743, RNode{196608, 201546, RTip{}, RTip{}}, RNode{917760, 917999, RTip{}, RTip{}}}}

def t56_2991() -> RT:
  RNode{124904, 124907, RNode{120782, 120831, RNode{120138, 120144, RNode{120077, 120084, t56_2992(), t56_2993()}, RNode{120598, 120628, t56_2994(), t56_2995()}}, RNode{122915, 122916, RNode{121505, 121519, t56_2996(), t56_2997()}, RNode{123200, 123209, t56_2998(), t56_2999()}}}, RNode{126555, 126555, RNode{126505, 126514, RNode{125264, 125273, t56_3000(), t56_3001()}, RNode{126537, 126537, t56_3002(), t56_3003()}}, RNode{126629, 126633, RNode{126572, 126578, t56_3004(), t56_3005()}, RNode{178208, 183969, t56_3006(), t56_3007()}}}}

def t56() -> RT:
  RNode{63744, 64109, RNode{3897, 3897, RNode{2784, 2787, t56_2872(), t56_2889()}, RNode{8182, 8188, t56_2906(), t56_2923()}}, RNode{71995, 72003, RNode{68297, 68326, t56_2940(), t56_2957()}, RNode{119977, 119980, t56_2974(), t56_2991()}}}

def up_56(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t56(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t56(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t56(), True{}, RTip{}, RTip{}}

# \p{Diacritic}: 214 ranges
def t57_3009() -> RT:
  RNode{96, 96, RTip{}, RTip{}}

def t57_3010() -> RT:
  RNode{180, 180, RTip{}, RTip{}}

def t57_3011() -> RT:
  RNode{848, 855, RTip{}, RTip{}}

def t57_3012() -> RT:
  RNode{884, 885, RTip{}, RTip{}}

def t57_3013() -> RT:
  RNode{900, 901, RTip{}, RTip{}}

def t57_3014() -> RT:
  RNode{1425, 1441, RTip{}, RTip{}}

def t57_3015() -> RT:
  RNode{1473, 1474, RTip{}, RTip{}}

def t57_3016() -> RT:
  RNode{1623, 1624, RTip{}, RTip{}}

def t57_3017() -> RT:
  RNode{1765, 1766, RTip{}, RTip{}}

def t57_3018() -> RT:
  RNode{1840, 1866, RTip{}, RTip{}}

def t57_3008() -> RT:
  RNode{1155, 1159, RNode{183, 184, RNode{168, 168, RNode{94, 94, RTip{}, t57_3009()}, RNode{175, 175, RTip{}, t57_3010()}}, RNode{861, 866, RNode{688, 846, RTip{}, t57_3011()}, RNode{890, 890, t57_3012(), t57_3013()}}}, RNode{1476, 1476, RNode{1443, 1469, RNode{1369, 1369, RTip{}, t57_3014()}, RNode{1471, 1471, RTip{}, t57_3015()}}, RNode{1759, 1760, RNode{1611, 1618, RTip{}, t57_3016()}, RNode{1770, 1772, t57_3017(), t57_3018()}}}}

def t57_3020() -> RT:
  RNode{2072, 2073, RTip{}, RTip{}}

def t57_3021() -> RT:
  RNode{2275, 2302, RTip{}, RTip{}}

def t57_3022() -> RT:
  RNode{2385, 2388, RTip{}, RTip{}}

def t57_3023() -> RT:
  RNode{2492, 2492, RTip{}, RTip{}}

def t57_3024() -> RT:
  RNode{2620, 2620, RTip{}, RTip{}}

def t57_3025() -> RT:
  RNode{2765, 2765, RTip{}, RTip{}}

def t57_3026() -> RT:
  RNode{2876, 2876, RTip{}, RTip{}}

def t57_3027() -> RT:
  RNode{2901, 2901, RTip{}, RTip{}}

def t57_3028() -> RT:
  RNode{3149, 3149, RTip{}, RTip{}}

def t57_3029() -> RT:
  RNode{3277, 3277, RTip{}, RTip{}}

def t57_3030() -> RT:
  RNode{3405, 3405, RTip{}, RTip{}}

def t57_3019() -> RT:
  RNode{2637, 2637, RNode{2364, 2364, RNode{2200, 2207, RNode{2027, 2037, RTip{}, t57_3020()}, RNode{2249, 2258, RTip{}, t57_3021()}}, RNode{2417, 2417, RNode{2381, 2381, RTip{}, t57_3022()}, RNode{2509, 2509, t57_3023(), t57_3024()}}}, RNode{3021, 3021, RNode{2813, 2815, RNode{2748, 2748, RTip{}, t57_3025()}, RNode{2893, 2893, t57_3026(), t57_3027()}}, RNode{3260, 3260, RNode{3132, 3132, RTip{}, t57_3028()}, RNode{3387, 3388, t57_3029(), t57_3030()}}}}

def t57_3032() -> RT:
  RNode{3655, 3660, RTip{}, RTip{}}

def t57_3033() -> RT:
  RNode{3784, 3788, RTip{}, RTip{}}

def t57_3034() -> RT:
  RNode{3895, 3895, RTip{}, RTip{}}

def t57_3035() -> RT:
  RNode{3902, 3903, RTip{}, RTip{}}

def t57_3036() -> RT:
  RNode{3974, 3975, RTip{}, RTip{}}

def t57_3037() -> RT:
  RNode{4153, 4154, RTip{}, RTip{}}

def t57_3038() -> RT:
  RNode{4201, 4205, RTip{}, RTip{}}

def t57_3039() -> RT:
  RNode{4239, 4239, RTip{}, RTip{}}

def t57_3040() -> RT:
  RNode{5908, 5909, RTip{}, RTip{}}

def t57_3041() -> RT:
  RNode{6089, 6099, RTip{}, RTip{}}

def t57_3042() -> RT:
  RNode{6457, 6459, RTip{}, RTip{}}

def t57_3031() -> RT:
  RNode{4038, 4038, RNode{3864, 3865, RNode{3662, 3662, RNode{3642, 3642, RTip{}, t57_3032()}, RNode{3770, 3770, RTip{}, t57_3033()}}, RNode{3897, 3897, RNode{3893, 3893, RTip{}, t57_3034()}, RNode{3970, 3972, t57_3035(), t57_3036()}}}, RNode{4250, 4251, RNode{4195, 4196, RNode{4151, 4151, RTip{}, t57_3037()}, RNode{4231, 4237, t57_3038(), t57_3039()}}, RNode{5940, 5940, RNode{4957, 4959, RTip{}, t57_3040()}, RNode{6109, 6109, t57_3041(), t57_3042()}}}}

def t57_3044() -> RT:
  RNode{6783, 6783, RTip{}, RTip{}}

def t57_3045() -> RT:
  RNode{6964, 6964, RTip{}, RTip{}}

def t57_3046() -> RT:
  RNode{7082, 7083, RTip{}, RTip{}}

def t57_3047() -> RT:
  RNode{7154, 7155, RTip{}, RTip{}}

def t57_3048() -> RT:
  RNode{7288, 7293, RTip{}, RTip{}}

def t57_3049() -> RT:
  RNode{7412, 7412, RTip{}, RTip{}}

def t57_3050() -> RT:
  RNode{7468, 7530, RTip{}, RTip{}}

def t57_3051() -> RT:
  RNode{7669, 7679, RTip{}, RTip{}}

def t57_3052() -> RT:
  RNode{8141, 8143, RTip{}, RTip{}}

def t57_3053() -> RT:
  RNode{8173, 8175, RTip{}, RTip{}}

def t57_3054() -> RT:
  RNode{11503, 11505, RTip{}, RTip{}}

def t57_3043() -> RT:
  RNode{7376, 7400, RNode{6980, 6980, RNode{6832, 6846, RNode{6773, 6780, RTip{}, t57_3044()}, RNode{6849, 6859, RTip{}, t57_3045()}}, RNode{7142, 7142, RNode{7019, 7027, RTip{}, t57_3046()}, RNode{7222, 7223, t57_3047(), t57_3048()}}}, RNode{8125, 8125, RNode{7415, 7417, RNode{7405, 7405, RTip{}, t57_3049()}, RNode{7620, 7631, t57_3050(), t57_3051()}}, RNode{8157, 8159, RNode{8127, 8129, RTip{}, t57_3052()}, RNode{8189, 8190, t57_3053(), t57_3054()}}}}

def t57_3056() -> RT:
  RNode{12441, 12444, RTip{}, RTip{}}

def t57_3057() -> RT:
  RNode{42620, 42621, RTip{}, RTip{}}

def t57_3058() -> RT:
  RNode{42736, 42737, RTip{}, RTip{}}

def t57_3059() -> RT:
  RNode{42888, 42890, RTip{}, RTip{}}

def t57_3060() -> RT:
  RNode{43014, 43014, RTip{}, RTip{}}

def t57_3061() -> RT:
  RNode{43232, 43249, RTip{}, RTip{}}

def t57_3062() -> RT:
  RNode{43347, 43347, RTip{}, RTip{}}

def t57_3063() -> RT:
  RNode{43456, 43456, RTip{}, RTip{}}

def t57_3064() -> RT:
  RNode{43711, 43714, RTip{}, RTip{}}

def t57_3065() -> RT:
  RNode{43867, 43871, RTip{}, RTip{}}

def t57_3066() -> RT:
  RNode{44012, 44013, RTip{}, RTip{}}

def t57_3055() -> RT:
  RNode{43052, 43052, RNode{42623, 42623, RNode{12540, 12540, RNode{12330, 12335, RTip{}, t57_3056()}, RNode{42607, 42607, RTip{}, t57_3057()}}, RNode{42752, 42785, RNode{42652, 42653, RTip{}, t57_3058()}, RNode{43000, 43001, t57_3059(), t57_3060()}}}, RNode{43493, 43493, RNode{43307, 43310, RNode{43204, 43204, RTip{}, t57_3061()}, RNode{43443, 43443, t57_3062(), t57_3063()}}, RNode{43766, 43766, RNode{43643, 43645, RTip{}, t57_3064()}, RNode{43881, 43883, t57_3065(), t57_3066()}}}}

def t57_3068() -> RT:
  RNode{65342, 65342, RTip{}, RTip{}}

def t57_3069() -> RT:
  RNode{65438, 65439, RTip{}, RTip{}}

def t57_3070() -> RT:
  RNode{67456, 67461, RTip{}, RTip{}}

def t57_3071() -> RT:
  RNode{67506, 67514, RTip{}, RTip{}}

def t57_3072() -> RT:
  RNode{68159, 68159, RTip{}, RTip{}}

def t57_3073() -> RT:
  RNode{68942, 68942, RTip{}, RTip{}}

def t57_3074() -> RT:
  RNode{69373, 69375, RTip{}, RTip{}}

def t57_3075() -> RT:
  RNode{69506, 69509, RTip{}, RTip{}}

def t57_3076() -> RT:
  RNode{69817, 69818, RTip{}, RTip{}}

def t57_3077() -> RT:
  RNode{70003, 70003, RTip{}, RTip{}}

def t57_3078() -> RT:
  RNode{70090, 70092, RTip{}, RTip{}}

def t57_3067() -> RT:
  RNode{68325, 68326, RNode{65507, 65507, RNode{65344, 65344, RNode{65056, 65071, RTip{}, t57_3068()}, RNode{65392, 65392, RTip{}, t57_3069()}}, RNode{67463, 67504, RNode{66272, 66272, RTip{}, t57_3070()}, RNode{68152, 68154, t57_3071(), t57_3072()}}}, RNode{69702, 69702, RNode{68969, 68973, RNode{68898, 68903, RTip{}, t57_3073()}, RNode{69446, 69456, t57_3074(), t57_3075()}}, RNode{69939, 69940, RNode{69744, 69744, RTip{}, t57_3076()}, RNode{70080, 70080, t57_3077(), t57_3078()}}}}

def t57_3080() -> RT:
  RNode{70459, 70460, RTip{}, RTip{}}

def t57_3081() -> RT:
  RNode{70512, 70516, RTip{}, RTip{}}

def t57_3082() -> RT:
  RNode{70625, 70626, RTip{}, RTip{}}

def t57_3083() -> RT:
  RNode{70726, 70726, RTip{}, RTip{}}

def t57_3084() -> RT:
  RNode{71103, 71104, RTip{}, RTip{}}

def t57_3085() -> RT:
  RNode{71467, 71467, RTip{}, RTip{}}

def t57_3086() -> RT:
  RNode{71997, 71998, RTip{}, RTip{}}

def t57_3087() -> RT:
  RNode{72160, 72160, RTip{}, RTip{}}

def t57_3088() -> RT:
  RNode{72345, 72345, RTip{}, RTip{}}

def t57_3089() -> RT:
  RNode{73026, 73026, RTip{}, RTip{}}

def t57_3090() -> RT:
  RNode{73111, 73111, RTip{}, RTip{}}

def t57_3079() -> RT:
  RNode{71231, 71231, RNode{70606, 70608, RNode{70477, 70477, RNode{70377, 70378, RTip{}, t57_3080()}, RNode{70502, 70508, RTip{}, t57_3081()}}, RNode{70722, 70722, RNode{70610, 70611, RTip{}, t57_3082()}, RNode{70850, 70851, t57_3083(), t57_3084()}}}, RNode{72244, 72244, RNode{71737, 71738, RNode{71350, 71351, RTip{}, t57_3085()}, RNode{72003, 72003, t57_3086(), t57_3087()}}, RNode{72767, 72767, RNode{72263, 72263, RTip{}, t57_3088()}, RNode{73028, 73029, t57_3089(), t57_3090()}}}}

def t57_3092() -> RT:
  RNode{78919, 78933, RTip{}, RTip{}}

def t57_3093() -> RT:
  RNode{92976, 92982, RTip{}, RTip{}}

def t57_3094() -> RT:
  RNode{94192, 94193, RTip{}, RTip{}}

def t57_3095() -> RT:
  RNode{110581, 110587, RTip{}, RTip{}}

def t57_3096() -> RT:
  RNode{118528, 118573, RTip{}, RTip{}}

def t57_3097() -> RT:
  RNode{119149, 119154, RTip{}, RTip{}}

def t57_3098() -> RT:
  RNode{119173, 119179, RTip{}, RTip{}}

def t57_3099() -> RT:
  RNode{122928, 122989, RTip{}, RTip{}}

def t57_3100() -> RT:
  RNode{123628, 123631, RTip{}, RTip{}}

def t57_3101() -> RT:
  RNode{125136, 125142, RTip{}, RTip{}}

def t57_3102() -> RT:
  RNode{125256, 125258, RTip{}, RTip{}}

def t57_3091() -> RT:
  RNode{118576, 118598, RNode{93547, 93548, RNode{90415, 90415, RNode{73562, 73562, RTip{}, t57_3092()}, RNode{92912, 92916, RTip{}, t57_3093()}}, RNode{110576, 110579, RNode{94095, 94111, RTip{}, t57_3094()}, RNode{110589, 110590, t57_3095(), t57_3096()}}}, RNode{123184, 123190, RNode{119163, 119170, RNode{119143, 119145, RTip{}, t57_3097()}, RNode{119210, 119213, t57_3098(), t57_3099()}}, RNode{124398, 124399, RNode{123566, 123566, RTip{}, t57_3100()}, RNode{125252, 125254, t57_3101(), t57_3102()}}}}

def t57() -> RT:
  RNode{11823, 11823, RNode{3530, 3530, RNode{1958, 1968, t57_3008(), t57_3019()}, RNode{6752, 6752, t57_3031(), t57_3043()}}, RNode{70197, 70198, RNode{64286, 64286, t57_3055(), t57_3067()}, RNode{73537, 73538, t57_3079(), t57_3091()}}}

def t57ia() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def t57na() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def up_57(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t57(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t57(), False{}, t57ia(), RTip{}}
        case True{}:
          UP{t57(), True{}, t57na(), RTip{}}

# \p{ASCII_Hex_Digit}: 3 ranges
def t58() -> RT:
  RNode{65, 70, RNode{48, 57, RTip{}, RTip{}}, RNode{97, 102, RTip{}, RTip{}}}

def up_58(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t58(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t58(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t58(), True{}, RTip{}, RTip{}}

# \p{Hex_Digit}: 6 ranges
def t59() -> RT:
  RNode{97, 102, RNode{48, 57, RTip{}, RNode{65, 70, RTip{}, RTip{}}}, RNode{65313, 65318, RNode{65296, 65305, RTip{}, RTip{}}, RNode{65345, 65350, RTip{}, RTip{}}}}

def up_59(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t59(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t59(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t59(), True{}, RTip{}, RTip{}}

# \p{Math}: 139 ranges
def t60_3104() -> RT:
  RNode{8242, 8244, RTip{}, RTip{}}

def t60_3103() -> RT:
  RNode{215, 215, RNode{124, 124, RNode{60, 62, RNode{43, 43, RTip{}, RTip{}}, RNode{94, 94, RTip{}, RTip{}}}, RNode{172, 172, RNode{126, 126, RTip{}, RTip{}}, RNode{177, 177, RTip{}, RTip{}}}}, RNode{1008, 1009, RNode{976, 978, RNode{247, 247, RTip{}, RTip{}}, RNode{981, 981, RTip{}, RTip{}}}, RNode{1542, 1544, RNode{1012, 1014, RTip{}, RTip{}}, RNode{8214, 8214, RTip{}, t60_3104()}}}}

def t60_3106() -> RT:
  RNode{8421, 8422, RTip{}, RTip{}}

def t60_3107() -> RT:
  RNode{8492, 8493, RTip{}, RTip{}}

def t60_3105() -> RT:
  RNode{8427, 8431, RNode{8314, 8318, RNode{8274, 8274, RNode{8260, 8260, RTip{}, RTip{}}, RNode{8289, 8292, RTip{}, RTip{}}}, RNode{8400, 8412, RNode{8330, 8334, RTip{}, RTip{}}, RNode{8417, 8417, RTip{}, t60_3106()}}}, RNode{8469, 8469, RNode{8455, 8455, RNode{8450, 8450, RTip{}, RTip{}}, RNode{8458, 8467, RTip{}, RTip{}}}, RNode{8484, 8484, RNode{8472, 8477, RTip{}, RTip{}}, RNode{8488, 8489, RTip{}, t60_3107()}}}}

def t60_3109() -> RT:
  RNode{9143, 9143, RTip{}, RTip{}}

def t60_3108() -> RT:
  RNode{8636, 8667, RNode{8592, 8615, RNode{8508, 8521, RNode{8499, 8504, RTip{}, RTip{}}, RNode{8523, 8523, RTip{}, RTip{}}}, RNode{8624, 8625, RNode{8617, 8622, RTip{}, RTip{}}, RNode{8630, 8631, RTip{}, RTip{}}}}, RNode{8968, 8971, RNode{8676, 8677, RNode{8669, 8669, RTip{}, RTip{}}, RNode{8692, 8959, RTip{}, RTip{}}}, RNode{9084, 9084, RNode{8992, 8993, RTip{}, RTip{}}, RNode{9115, 9141, RTip{}, t60_3109()}}}}

def t60_3111() -> RT:
  RNode{9698, 9698, RTip{}, RTip{}}

def t60_3112() -> RT:
  RNode{10176, 10239, RTip{}, RTip{}}

def t60_3110() -> RT:
  RNode{9700, 9700, RNode{9660, 9665, RNode{9632, 9633, RNode{9180, 9186, RTip{}, RTip{}}, RNode{9646, 9655, RTip{}, RTip{}}}, RNode{9674, 9675, RNode{9670, 9671, RTip{}, RTip{}}, RNode{9679, 9683, RTip{}, t60_3111()}}}, RNode{9792, 9792, RNode{9720, 9727, RNode{9703, 9708, RTip{}, RTip{}}, RNode{9733, 9734, RTip{}, RTip{}}}, RNode{9824, 9827, RNode{9794, 9794, RTip{}, RTip{}}, RNode{9837, 9839, RTip{}, t60_3112()}}}}

def t60_3114() -> RT:
  RNode{119894, 119964, RTip{}, RTip{}}

def t60_3113() -> RT:
  RNode{65340, 65340, RNode{65121, 65126, RNode{11079, 11084, RNode{11056, 11076, RTip{}, RTip{}}, RNode{64297, 64297, RTip{}, RTip{}}}, RNode{65291, 65291, RNode{65128, 65128, RTip{}, RTip{}}, RNode{65308, 65310, RTip{}, RTip{}}}}, RNode{65506, 65506, RNode{65372, 65372, RNode{65342, 65342, RTip{}, RTip{}}, RNode{65374, 65374, RTip{}, RTip{}}}, RNode{69006, 69007, RNode{65513, 65516, RTip{}, RTip{}}, RNode{119808, 119892, RTip{}, t60_3114()}}}}

def t60_3116() -> RT:
  RNode{120071, 120074, RTip{}, RTip{}}

def t60_3117() -> RT:
  RNode{120488, 120779, RTip{}, RTip{}}

def t60_3115() -> RT:
  RNode{120077, 120084, RNode{119982, 119993, RNode{119973, 119974, RNode{119970, 119970, RTip{}, RTip{}}, RNode{119977, 119980, RTip{}, RTip{}}}, RNode{119997, 120003, RNode{119995, 119995, RTip{}, RTip{}}, RNode{120005, 120069, RTip{}, t60_3116()}}}, RNode{120128, 120132, RNode{120094, 120121, RNode{120086, 120092, RTip{}, RTip{}}, RNode{120123, 120126, RTip{}, RTip{}}}, RNode{120138, 120144, RNode{120134, 120134, RTip{}, RTip{}}, RNode{120146, 120485, RTip{}, t60_3117()}}}}

def t60_3119() -> RT:
  RNode{126548, 126548, RTip{}, RTip{}}

def t60_3118() -> RT:
  RNode{126521, 126521, RNode{126500, 126500, RNode{126469, 126495, RNode{126464, 126467, RTip{}, RTip{}}, RNode{126497, 126498, RTip{}, RTip{}}}, RNode{126505, 126514, RNode{126503, 126503, RTip{}, RTip{}}, RNode{126516, 126519, RTip{}, RTip{}}}}, RNode{126537, 126537, RNode{126530, 126530, RNode{126523, 126523, RTip{}, RTip{}}, RNode{126535, 126535, RTip{}, RTip{}}}, RNode{126541, 126543, RNode{126539, 126539, RTip{}, RTip{}}, RNode{126545, 126546, RTip{}, t60_3119()}}}}

def t60_3121() -> RT:
  RNode{126572, 126578, RTip{}, RTip{}}

def t60_3122() -> RT:
  RNode{126704, 126705, RTip{}, RTip{}}

def t60_3120() -> RT:
  RNode{126580, 126583, RNode{126559, 126559, RNode{126555, 126555, RNode{126553, 126553, RTip{}, RTip{}}, RNode{126557, 126557, RTip{}, RTip{}}}, RNode{126564, 126564, RNode{126561, 126562, RTip{}, RTip{}}, RNode{126567, 126570, RTip{}, t60_3121()}}}, RNode{126603, 126619, RNode{126590, 126590, RNode{126585, 126588, RTip{}, RTip{}}, RNode{126592, 126601, RTip{}, RTip{}}}, RNode{126629, 126633, RNode{126625, 126627, RTip{}, RTip{}}, RNode{126635, 126651, RTip{}, t60_3122()}}}}

def t60() -> RT:
  RNode{10496, 11007, RNode{8495, 8497, RNode{8256, 8256, t60_3103(), t60_3105()}, RNode{9168, 9168, t60_3108(), t60_3110()}}, RNode{120782, 120831, RNode{119966, 119967, t60_3113(), t60_3115()}, RNode{126551, 126551, t60_3118(), t60_3120()}}}

def t60ia_3123() -> RT:
  RNode{917, 917, RTip{}, RTip{}}

def t60ia_3124() -> RT:
  RNode{929, 929, RTip{}, RTip{}}

def t60ia_3125() -> RT:
  RNode{949, 949, RTip{}, RTip{}}

def t60ia_3126() -> RT:
  RNode{954, 954, RTip{}, RTip{}}

def t60ia_3127() -> RT:
  RNode{966, 966, RTip{}, RTip{}}

def t60ia() -> RT:
  RNode{934, 934, RNode{920, 920, RNode{914, 914, RTip{}, t60ia_3123()}, RNode{922, 922, RTip{}, t60ia_3124()}}, RNode{952, 952, RNode{946, 946, RTip{}, t60ia_3125()}, RNode{961, 961, t60ia_3126(), t60ia_3127()}}}

def t60na() -> RT:
  RNode{981, 981, RNode{976, 977, RTip{}, RTip{}}, RNode{1008, 1009, RTip{}, RNode{1012, 1013, RTip{}, RTip{}}}}

def up_60(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t60(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t60(), False{}, t60ia(), RTip{}}
        case True{}:
          UP{t60(), True{}, t60na(), RTip{}}

# \p{Dash}: 24 ranges
def t61_3128() -> RT:
  RNode{45, 45, RTip{}, RNode{1418, 1418, RTip{}, RTip{}}}

def t61_3129() -> RT:
  RNode{5120, 5120, RTip{}, RNode{6150, 6150, RTip{}, RTip{}}}

def t61_3130() -> RT:
  RNode{8275, 8275, RTip{}, RNode{8315, 8315, RTip{}, RTip{}}}

def t61_3131() -> RT:
  RNode{8722, 8722, RTip{}, RNode{11799, 11799, RTip{}, RTip{}}}

def t61_3132() -> RT:
  RNode{11834, 11835, RTip{}, RNode{11840, 11840, RTip{}, RTip{}}}

def t61_3133() -> RT:
  RNode{12316, 12316, RTip{}, RNode{12336, 12336, RTip{}, RTip{}}}

def t61_3134() -> RT:
  RNode{65073, 65074, RTip{}, RNode{65112, 65112, RTip{}, RTip{}}}

def t61_3135() -> RT:
  RNode{68974, 68974, RNode{65293, 65293, RTip{}, RTip{}}, RNode{69293, 69293, RTip{}, RTip{}}}

def t61() -> RT:
  RNode{11802, 11802, RNode{8208, 8213, RNode{1470, 1470, t61_3128(), t61_3129()}, RNode{8331, 8331, t61_3130(), t61_3131()}}, RNode{12448, 12448, RNode{11869, 11869, t61_3132(), t61_3133()}, RNode{65123, 65123, t61_3134(), t61_3135()}}}

def up_61(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t61(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t61(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t61(), True{}, RTip{}, RTip{}}

# \p{Ideographic}: 21 ranges
def t62_3136() -> RT:
  RNode{12294, 12295, RTip{}, RTip{}}

def t62_3137() -> RT:
  RNode{12344, 12346, RTip{}, RNode{13312, 19903, RTip{}, RTip{}}}

def t62_3138() -> RT:
  RNode{63744, 64109, RTip{}, RNode{64112, 64217, RTip{}, RTip{}}}

def t62_3139() -> RT:
  RNode{94208, 100343, RTip{}, RNode{100352, 101589, RTip{}, RTip{}}}

def t62_3140() -> RT:
  RNode{110960, 111355, RTip{}, RTip{}}

def t62_3141() -> RT:
  RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}

def t62_3142() -> RT:
  RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}

def t62_3143() -> RT:
  RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}

def t62() -> RT:
  RNode{101631, 101640, RNode{19968, 40959, RNode{12321, 12329, t62_3136(), t62_3137()}, RNode{94180, 94180, t62_3138(), t62_3139()}}, RNode{178208, 183969, RNode{131072, 173791, t62_3140(), t62_3141()}, RNode{194560, 195101, t62_3142(), t62_3143()}}}

def up_62(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t62(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t62(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t62(), True{}, RTip{}, RTip{}}

# \p{Cased}: 159 ranges
def t63_3145() -> RT:
  RNode{181, 181, RTip{}, RTip{}}

def t63_3146() -> RT:
  RNode{444, 447, RTip{}, RTip{}}

def t63_3147() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def t63_3148() -> RT:
  RNode{902, 902, RTip{}, RTip{}}

def t63_3144() -> RT:
  RNode{452, 659, RNode{186, 186, RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, t63_3145()}}, RNode{216, 246, RNode{192, 214, RTip{}, RTip{}}, RNode{248, 442, RTip{}, t63_3146()}}}, RNode{880, 883, RNode{704, 705, RNode{661, 696, RTip{}, RTip{}}, RNode{736, 740, RTip{}, t63_3147()}}, RNode{890, 893, RNode{886, 887, RTip{}, RTip{}}, RNode{895, 895, RTip{}, t63_3148()}}}}

def t63_3150() -> RT:
  RNode{1015, 1153, RTip{}, RTip{}}

def t63_3151() -> RT:
  RNode{4295, 4295, RTip{}, RTip{}}

def t63_3152() -> RT:
  RNode{5112, 5117, RTip{}, RTip{}}

def t63_3153() -> RT:
  RNode{7680, 7957, RTip{}, RTip{}}

def t63_3149() -> RT:
  RNode{4301, 4301, RNode{1162, 1327, RNode{910, 929, RNode{908, 908, RTip{}, RTip{}}, RNode{931, 1013, RTip{}, t63_3150()}}, RNode{1376, 1416, RNode{1329, 1366, RTip{}, RTip{}}, RNode{4256, 4293, RTip{}, t63_3151()}}}, RNode{7296, 7306, RNode{4348, 4351, RNode{4304, 4346, RTip{}, RTip{}}, RNode{5024, 5109, RTip{}, t63_3152()}}, RNode{7357, 7359, RNode{7312, 7354, RTip{}, RTip{}}, RNode{7424, 7615, RTip{}, t63_3153()}}}}

def t63_3155() -> RT:
  RNode{8025, 8025, RTip{}, RTip{}}

def t63_3156() -> RT:
  RNode{8118, 8124, RTip{}, RTip{}}

def t63_3157() -> RT:
  RNode{8150, 8155, RTip{}, RTip{}}

def t63_3158() -> RT:
  RNode{8319, 8319, RTip{}, RTip{}}

def t63_3154() -> RT:
  RNode{8126, 8126, RNode{8027, 8027, RNode{8008, 8013, RNode{7968, 8005, RTip{}, RTip{}}, RNode{8016, 8023, RTip{}, t63_3155()}}, RNode{8031, 8061, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8064, 8116, RTip{}, t63_3156()}}}, RNode{8160, 8172, RNode{8134, 8140, RNode{8130, 8132, RTip{}, RTip{}}, RNode{8144, 8147, RTip{}, t63_3157()}}, RNode{8182, 8188, RNode{8178, 8180, RTip{}, RTip{}}, RNode{8305, 8305, RTip{}, t63_3158()}}}}

def t63_3160() -> RT:
  RNode{8469, 8469, RTip{}, RTip{}}

def t63_3161() -> RT:
  RNode{8490, 8493, RTip{}, RTip{}}

def t63_3162() -> RT:
  RNode{8526, 8526, RTip{}, RTip{}}

def t63_3163() -> RT:
  RNode{11499, 11502, RTip{}, RTip{}}

def t63_3159() -> RT:
  RNode{8495, 8500, RNode{8473, 8477, RNode{8455, 8455, RNode{8450, 8450, RTip{}, RTip{}}, RNode{8458, 8467, RTip{}, t63_3160()}}, RNode{8486, 8486, RNode{8484, 8484, RTip{}, RTip{}}, RNode{8488, 8488, RTip{}, t63_3161()}}}, RNode{8544, 8575, RNode{8508, 8511, RNode{8505, 8505, RTip{}, RTip{}}, RNode{8517, 8521, RTip{}, t63_3162()}}, RNode{9398, 9449, RNode{8579, 8580, RTip{}, RTip{}}, RNode{11264, 11492, RTip{}, t63_3163()}}}}

def t63_3165() -> RT:
  RNode{42560, 42605, RTip{}, RTip{}}

def t63_3166() -> RT:
  RNode{42960, 42961, RTip{}, RTip{}}

def t63_3167() -> RT:
  RNode{43824, 43866, RTip{}, RTip{}}

def t63_3168() -> RT:
  RNode{65313, 65338, RTip{}, RTip{}}

def t63_3164() -> RT:
  RNode{42963, 42963, RNode{42624, 42653, RNode{11559, 11559, RNode{11520, 11557, RTip{}, RTip{}}, RNode{11565, 11565, RTip{}, t63_3165()}}, RNode{42891, 42894, RNode{42786, 42887, RTip{}, RTip{}}, RNode{42896, 42957, RTip{}, t63_3166()}}}, RNode{43868, 43881, RNode{42994, 42998, RNode{42965, 42972, RTip{}, RTip{}}, RNode{43000, 43002, RTip{}, t63_3167()}}, RNode{64256, 64262, RNode{43888, 43967, RTip{}, RTip{}}, RNode{64275, 64279, RTip{}, t63_3168()}}}}

def t63_3170() -> RT:
  RNode{66928, 66938, RTip{}, RTip{}}

def t63_3171() -> RT:
  RNode{66979, 66993, RTip{}, RTip{}}

def t63_3172() -> RT:
  RNode{67463, 67504, RTip{}, RTip{}}

def t63_3173() -> RT:
  RNode{68976, 68997, RTip{}, RTip{}}

def t63_3169() -> RT:
  RNode{66995, 67001, RNode{66940, 66954, RNode{66736, 66771, RNode{66560, 66639, RTip{}, RTip{}}, RNode{66776, 66811, RTip{}, t63_3170()}}, RNode{66964, 66965, RNode{66956, 66962, RTip{}, RTip{}}, RNode{66967, 66977, RTip{}, t63_3171()}}}, RNode{67506, 67514, RNode{67456, 67456, RNode{67003, 67004, RTip{}, RTip{}}, RNode{67459, 67461, RTip{}, t63_3172()}}, RNode{68800, 68850, RNode{68736, 68786, RTip{}, RTip{}}, RNode{68944, 68965, RTip{}, t63_3173()}}}}

def t63_3175() -> RT:
  RNode{119966, 119967, RTip{}, RTip{}}

def t63_3176() -> RT:
  RNode{119995, 119995, RTip{}, RTip{}}

def t63_3177() -> RT:
  RNode{120086, 120092, RTip{}, RTip{}}

def t63_3178() -> RT:
  RNode{120138, 120144, RTip{}, RTip{}}

def t63_3174() -> RT:
  RNode{119997, 120003, RNode{119970, 119970, RNode{119808, 119892, RNode{93760, 93823, RTip{}, RTip{}}, RNode{119894, 119964, RTip{}, t63_3175()}}, RNode{119977, 119980, RNode{119973, 119974, RTip{}, RTip{}}, RNode{119982, 119993, RTip{}, t63_3176()}}}, RNode{120094, 120121, RNode{120071, 120074, RNode{120005, 120069, RTip{}, RTip{}}, RNode{120077, 120084, RTip{}, t63_3177()}}, RNode{120128, 120132, RNode{120123, 120126, RTip{}, RTip{}}, RNode{120134, 120134, RTip{}, t63_3178()}}}}

def t63_3180() -> RT:
  RNode{120572, 120596, RTip{}, RTip{}}

def t63_3181() -> RT:
  RNode{120714, 120744, RTip{}, RTip{}}

def t63_3182() -> RT:
  RNode{122661, 122666, RTip{}, RTip{}}

def t63_3183() -> RT:
  RNode{127344, 127369, RTip{}, RTip{}}

def t63_3179() -> RT:
  RNode{120746, 120770, RNode{120598, 120628, RNode{120514, 120538, RNode{120488, 120512, RTip{}, RTip{}}, RNode{120540, 120570, RTip{}, t63_3180()}}, RNode{120656, 120686, RNode{120630, 120654, RTip{}, RTip{}}, RNode{120688, 120712, RTip{}, t63_3181()}}}, RNode{122928, 122989, RNode{122624, 122633, RNode{120772, 120779, RTip{}, RTip{}}, RNode{122635, 122654, RTip{}, t63_3182()}}, RNode{127280, 127305, RNode{125184, 125251, RTip{}, RTip{}}, RNode{127312, 127337, RTip{}, t63_3183()}}}}

def t63() -> RT:
  RNode{11506, 11507, RNode{7960, 7965, RNode{904, 906, t63_3144(), t63_3149()}, RNode{8336, 8348, t63_3154(), t63_3159()}}, RNode{71840, 71903, RNode{65345, 65370, t63_3164(), t63_3169()}, RNode{120146, 120485, t63_3174(), t63_3179()}}}

def up_63(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t63(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t63(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t63(), True{}, RTip{}, RTip{}}

# \p{Case_Ignorable}: 452 ranges
def t64_3185() -> RT:
  RNode{39, 39, RTip{}, RNode{46, 46, RTip{}, RTip{}}}

def t64_3186() -> RT:
  RNode{96, 96, RNode{94, 94, RTip{}, RTip{}}, RNode{168, 168, RTip{}, RTip{}}}

def t64_3187() -> RT:
  RNode{175, 175, RTip{}, RNode{180, 180, RTip{}, RTip{}}}

def t64_3188() -> RT:
  RNode{884, 885, RNode{688, 879, RTip{}, RTip{}}, RNode{890, 890, RTip{}, RTip{}}}

def t64_3189() -> RT:
  RNode{903, 903, RTip{}, RNode{1155, 1161, RTip{}, RTip{}}}

def t64_3190() -> RT:
  RNode{1425, 1469, RNode{1375, 1375, RTip{}, RTip{}}, RNode{1471, 1471, RTip{}, RTip{}}}

def t64_3191() -> RT:
  RNode{1476, 1477, RTip{}, RNode{1479, 1479, RTip{}, RTip{}}}

def t64_3192() -> RT:
  RNode{1552, 1562, RNode{1536, 1541, RTip{}, RTip{}}, RNode{1564, 1564, RTip{}, RTip{}}}

def t64_3193() -> RT:
  RNode{1611, 1631, RTip{}, RNode{1648, 1648, RTip{}, RTip{}}}

def t64_3194() -> RT:
  RNode{1770, 1773, RNode{1759, 1768, RTip{}, RTip{}}, RNode{1807, 1807, RTip{}, RTip{}}}

def t64_3195() -> RT:
  RNode{1840, 1866, RTip{}, RNode{1958, 1968, RTip{}, RTip{}}}

def t64_3196() -> RT:
  RNode{2045, 2045, RNode{2042, 2042, RTip{}, RTip{}}, RNode{2070, 2093, RTip{}, RTip{}}}

def t64_3197() -> RT:
  RNode{2184, 2184, RTip{}, RNode{2192, 2193, RTip{}, RTip{}}}

def t64_3198() -> RT:
  RNode{2362, 2362, RNode{2249, 2306, RTip{}, RTip{}}, RNode{2364, 2364, RTip{}, RTip{}}}

def t64_3199() -> RT:
  RNode{2381, 2381, RTip{}, RNode{2385, 2391, RTip{}, RTip{}}}

def t64_3200() -> RT:
  RNode{2433, 2433, RNode{2417, 2417, RTip{}, RTip{}}, RNode{2492, 2492, RTip{}, RTip{}}}

def t64_3184() -> RT:
  RNode{1600, 1600, RNode{900, 901, RNode{173, 173, RNode{58, 58, t64_3185(), t64_3186()}, RNode{183, 184, t64_3187(), t64_3188()}}, RNode{1473, 1474, RNode{1369, 1369, t64_3189(), t64_3190()}, RNode{1524, 1524, t64_3191(), t64_3192()}}}, RNode{2137, 2139, RNode{1809, 1809, RNode{1750, 1757, t64_3193(), t64_3194()}, RNode{2027, 2037, t64_3195(), t64_3196()}}, RNode{2369, 2376, RNode{2199, 2207, t64_3197(), t64_3198()}, RNode{2402, 2403, t64_3199(), t64_3200()}}}}

def t64_3202() -> RT:
  RNode{2509, 2509, RTip{}, RNode{2530, 2531, RTip{}, RTip{}}}

def t64_3203() -> RT:
  RNode{2620, 2620, RNode{2561, 2562, RTip{}, RTip{}}, RNode{2625, 2626, RTip{}, RTip{}}}

def t64_3204() -> RT:
  RNode{2635, 2637, RTip{}, RNode{2641, 2641, RTip{}, RTip{}}}

def t64_3205() -> RT:
  RNode{2689, 2690, RNode{2677, 2677, RTip{}, RTip{}}, RNode{2748, 2748, RTip{}, RTip{}}}

def t64_3206() -> RT:
  RNode{2759, 2760, RTip{}, RNode{2765, 2765, RTip{}, RTip{}}}

def t64_3207() -> RT:
  RNode{2817, 2817, RNode{2810, 2815, RTip{}, RTip{}}, RNode{2876, 2876, RTip{}, RTip{}}}

def t64_3208() -> RT:
  RNode{2881, 2884, RTip{}, RNode{2893, 2893, RTip{}, RTip{}}}

def t64_3209() -> RT:
  RNode{2946, 2946, RNode{2914, 2915, RTip{}, RTip{}}, RNode{3008, 3008, RTip{}, RTip{}}}

def t64_3210() -> RT:
  RNode{3072, 3072, RTip{}, RNode{3076, 3076, RTip{}, RTip{}}}

def t64_3211() -> RT:
  RNode{3142, 3144, RNode{3134, 3136, RTip{}, RTip{}}, RNode{3146, 3149, RTip{}, RTip{}}}

def t64_3212() -> RT:
  RNode{3170, 3171, RTip{}, RNode{3201, 3201, RTip{}, RTip{}}}

def t64_3213() -> RT:
  RNode{3270, 3270, RNode{3263, 3263, RTip{}, RTip{}}, RNode{3276, 3277, RTip{}, RTip{}}}

def t64_3214() -> RT:
  RNode{3328, 3329, RTip{}, RNode{3387, 3388, RTip{}, RTip{}}}

def t64_3215() -> RT:
  RNode{3426, 3427, RNode{3405, 3405, RTip{}, RTip{}}, RNode{3457, 3457, RTip{}, RTip{}}}

def t64_3216() -> RT:
  RNode{3542, 3542, RNode{3538, 3540, RTip{}, RTip{}}, RNode{3633, 3633, RTip{}, RTip{}}}

def t64_3217() -> RT:
  RNode{3761, 3761, RNode{3654, 3662, RTip{}, RTip{}}, RNode{3764, 3772, RTip{}, RTip{}}}

def t64_3201() -> RT:
  RNode{3021, 3021, RNode{2753, 2757, RNode{2631, 2632, RNode{2558, 2558, t64_3202(), t64_3203()}, RNode{2672, 2673, t64_3204(), t64_3205()}}, RNode{2879, 2879, RNode{2786, 2787, t64_3206(), t64_3207()}, RNode{2901, 2902, t64_3208(), t64_3209()}}}, RNode{3298, 3299, RNode{3157, 3158, RNode{3132, 3132, t64_3210(), t64_3211()}, RNode{3260, 3260, t64_3212(), t64_3213()}}, RNode{3530, 3530, RNode{3393, 3396, t64_3214(), t64_3215()}, RNode{3636, 3642, t64_3216(), t64_3217()}}}}

def t64_3219() -> RT:
  RNode{3784, 3790, RTip{}, RNode{3864, 3865, RTip{}, RTip{}}}

def t64_3220() -> RT:
  RNode{3897, 3897, RNode{3895, 3895, RTip{}, RTip{}}, RNode{3953, 3966, RTip{}, RTip{}}}

def t64_3221() -> RT:
  RNode{3974, 3975, RTip{}, RNode{3981, 3991, RTip{}, RTip{}}}

def t64_3222() -> RT:
  RNode{4141, 4144, RNode{4038, 4038, RTip{}, RTip{}}, RNode{4146, 4151, RTip{}, RTip{}}}

def t64_3223() -> RT:
  RNode{4157, 4158, RTip{}, RNode{4184, 4185, RTip{}, RTip{}}}

def t64_3224() -> RT:
  RNode{4226, 4226, RNode{4209, 4212, RTip{}, RTip{}}, RNode{4229, 4230, RTip{}, RTip{}}}

def t64_3225() -> RT:
  RNode{4253, 4253, RTip{}, RNode{4348, 4348, RTip{}, RTip{}}}

def t64_3226() -> RT:
  RNode{5938, 5939, RNode{5906, 5908, RTip{}, RTip{}}, RNode{5970, 5971, RTip{}, RTip{}}}

def t64_3227() -> RT:
  RNode{6068, 6069, RTip{}, RNode{6071, 6077, RTip{}, RTip{}}}

def t64_3228() -> RT:
  RNode{6103, 6103, RNode{6089, 6099, RTip{}, RTip{}}, RNode{6109, 6109, RTip{}, RTip{}}}

def t64_3229() -> RT:
  RNode{6211, 6211, RTip{}, RNode{6277, 6278, RTip{}, RTip{}}}

def t64_3230() -> RT:
  RNode{6439, 6440, RNode{6432, 6434, RTip{}, RTip{}}, RNode{6450, 6450, RTip{}, RTip{}}}

def t64_3231() -> RT:
  RNode{6679, 6680, RTip{}, RNode{6683, 6683, RTip{}, RTip{}}}

def t64_3232() -> RT:
  RNode{6752, 6752, RNode{6744, 6750, RTip{}, RTip{}}, RNode{6754, 6754, RTip{}, RTip{}}}

def t64_3233() -> RT:
  RNode{6771, 6780, RTip{}, RNode{6783, 6783, RTip{}, RTip{}}}

def t64_3234() -> RT:
  RNode{6912, 6915, RNode{6832, 6862, RTip{}, RTip{}}, RNode{6964, 6964, RTip{}, RTip{}}}

def t64_3218() -> RT:
  RNode{6002, 6003, RNode{4153, 4154, RNode{3968, 3972, RNode{3893, 3893, t64_3219(), t64_3220()}, RNode{3993, 4028, t64_3221(), t64_3222()}}, RNode{4237, 4237, RNode{4190, 4192, t64_3223(), t64_3224()}, RNode{4957, 4959, t64_3225(), t64_3226()}}}, RNode{6457, 6459, RNode{6155, 6159, RNode{6086, 6086, t64_3227(), t64_3228()}, RNode{6313, 6313, t64_3229(), t64_3230()}}, RNode{6757, 6764, RNode{6742, 6742, t64_3231(), t64_3232()}, RNode{6823, 6823, t64_3233(), t64_3234()}}}}

def t64_3236() -> RT:
  RNode{6972, 6972, RTip{}, RNode{6978, 6978, RTip{}, RTip{}}}

def t64_3237() -> RT:
  RNode{7074, 7077, RNode{7040, 7041, RTip{}, RTip{}}, RNode{7080, 7081, RTip{}, RTip{}}}

def t64_3238() -> RT:
  RNode{7142, 7142, RTip{}, RNode{7144, 7145, RTip{}, RTip{}}}

def t64_3239() -> RT:
  RNode{7212, 7219, RNode{7151, 7153, RTip{}, RTip{}}, RNode{7222, 7223, RTip{}, RTip{}}}

def t64_3240() -> RT:
  RNode{7376, 7378, RTip{}, RNode{7380, 7392, RTip{}, RTip{}}}

def t64_3241() -> RT:
  RNode{7412, 7412, RNode{7405, 7405, RTip{}, RTip{}}, RNode{7416, 7417, RTip{}, RTip{}}}

def t64_3242() -> RT:
  RNode{7544, 7544, RTip{}, RNode{7579, 7679, RTip{}, RTip{}}}

def t64_3243() -> RT:
  RNode{8141, 8143, RNode{8127, 8129, RTip{}, RTip{}}, RNode{8157, 8159, RTip{}, RTip{}}}

def t64_3244() -> RT:
  RNode{8189, 8190, RTip{}, RNode{8203, 8207, RTip{}, RTip{}}}

def t64_3245() -> RT:
  RNode{8231, 8231, RNode{8228, 8228, RTip{}, RTip{}}, RNode{8234, 8238, RTip{}, RTip{}}}

def t64_3246() -> RT:
  RNode{8294, 8303, RTip{}, RNode{8305, 8305, RTip{}, RTip{}}}

def t64_3247() -> RT:
  RNode{8400, 8432, RNode{8336, 8348, RTip{}, RTip{}}, RNode{11388, 11389, RTip{}, RTip{}}}

def t64_3248() -> RT:
  RNode{11631, 11631, RTip{}, RNode{11647, 11647, RTip{}, RTip{}}}

def t64_3249() -> RT:
  RNode{12293, 12293, RNode{11823, 11823, RTip{}, RTip{}}, RNode{12330, 12333, RTip{}, RTip{}}}

def t64_3250() -> RT:
  RNode{12441, 12446, RNode{12347, 12347, RTip{}, RTip{}}, RNode{12540, 12542, RTip{}, RTip{}}}

def t64_3251() -> RT:
  RNode{42508, 42508, RNode{42232, 42237, RTip{}, RTip{}}, RNode{42607, 42610, RTip{}, RTip{}}}

def t64_3235() -> RT:
  RNode{8173, 8175, RNode{7288, 7293, RNode{7083, 7085, RNode{7019, 7027, t64_3236(), t64_3237()}, RNode{7149, 7149, t64_3238(), t64_3239()}}, RNode{7468, 7530, RNode{7394, 7400, t64_3240(), t64_3241()}, RNode{8125, 8125, t64_3242(), t64_3243()}}}, RNode{11503, 11505, RNode{8288, 8292, RNode{8216, 8217, t64_3244(), t64_3245()}, RNode{8319, 8319, t64_3246(), t64_3247()}}, RNode{12337, 12341, RNode{11744, 11775, t64_3248(), t64_3249()}, RNode{40981, 40981, t64_3250(), t64_3251()}}}}

def t64_3253() -> RT:
  RNode{42623, 42623, RTip{}, RNode{42652, 42655, RTip{}, RTip{}}}

def t64_3254() -> RT:
  RNode{42864, 42864, RNode{42752, 42785, RTip{}, RTip{}}, RNode{42888, 42890, RTip{}, RTip{}}}

def t64_3255() -> RT:
  RNode{43000, 43001, RTip{}, RNode{43010, 43010, RTip{}, RTip{}}}

def t64_3256() -> RT:
  RNode{43045, 43046, RNode{43019, 43019, RTip{}, RTip{}}, RNode{43052, 43052, RTip{}, RTip{}}}

def t64_3257() -> RT:
  RNode{43232, 43249, RTip{}, RNode{43263, 43263, RTip{}, RTip{}}}

def t64_3258() -> RT:
  RNode{43392, 43394, RNode{43335, 43345, RTip{}, RTip{}}, RNode{43443, 43443, RTip{}, RTip{}}}

def t64_3259() -> RT:
  RNode{43452, 43453, RTip{}, RNode{43471, 43471, RTip{}, RTip{}}}

def t64_3260() -> RT:
  RNode{43569, 43570, RNode{43561, 43566, RTip{}, RTip{}}, RNode{43573, 43574, RTip{}, RTip{}}}

def t64_3261() -> RT:
  RNode{43596, 43596, RTip{}, RNode{43632, 43632, RTip{}, RTip{}}}

def t64_3262() -> RT:
  RNode{43698, 43700, RNode{43696, 43696, RTip{}, RTip{}}, RNode{43703, 43704, RTip{}, RTip{}}}

def t64_3263() -> RT:
  RNode{43713, 43713, RTip{}, RNode{43741, 43741, RTip{}, RTip{}}}

def t64_3264() -> RT:
  RNode{43766, 43766, RNode{43763, 43764, RTip{}, RTip{}}, RNode{43867, 43871, RTip{}, RTip{}}}

def t64_3265() -> RT:
  RNode{44005, 44005, RTip{}, RNode{44008, 44008, RTip{}, RTip{}}}

def t64_3266() -> RT:
  RNode{64434, 64450, RNode{64286, 64286, RTip{}, RTip{}}, RNode{65024, 65039, RTip{}, RTip{}}}

def t64_3267() -> RT:
  RNode{65056, 65071, RTip{}, RNode{65106, 65106, RTip{}, RTip{}}}

def t64_3268() -> RT:
  RNode{65287, 65287, RNode{65279, 65279, RTip{}, RTip{}}, RNode{65294, 65294, RTip{}, RTip{}}}

def t64_3252() -> RT:
  RNode{43587, 43587, RNode{43204, 43205, RNode{42994, 42996, RNode{42736, 42737, t64_3253(), t64_3254()}, RNode{43014, 43014, t64_3255(), t64_3256()}}, RNode{43446, 43449, RNode{43302, 43309, t64_3257(), t64_3258()}, RNode{43493, 43494, t64_3259(), t64_3260()}}}, RNode{43881, 43883, RNode{43710, 43711, RNode{43644, 43644, t64_3261(), t64_3262()}, RNode{43756, 43757, t64_3263(), t64_3264()}}, RNode{65043, 65043, RNode{44013, 44013, t64_3265(), t64_3266()}, RNode{65109, 65109, t64_3267(), t64_3268()}}}}

def t64_3270() -> RT:
  RNode{65342, 65342, RTip{}, RNode{65344, 65344, RTip{}, RTip{}}}

def t64_3271() -> RT:
  RNode{65507, 65507, RNode{65438, 65439, RTip{}, RTip{}}, RNode{65529, 65531, RTip{}, RTip{}}}

def t64_3272() -> RT:
  RNode{66272, 66272, RTip{}, RNode{66422, 66426, RTip{}, RTip{}}}

def t64_3273() -> RT:
  RNode{67506, 67514, RNode{67463, 67504, RTip{}, RTip{}}, RNode{68097, 68099, RTip{}, RTip{}}}

def t64_3274() -> RT:
  RNode{68108, 68111, RTip{}, RNode{68152, 68154, RTip{}, RTip{}}}

def t64_3275() -> RT:
  RNode{68900, 68903, RNode{68325, 68326, RTip{}, RTip{}}, RNode{68942, 68942, RTip{}, RTip{}}}

def t64_3276() -> RT:
  RNode{68975, 68975, RTip{}, RNode{69291, 69292, RTip{}, RTip{}}}

def t64_3277() -> RT:
  RNode{69506, 69509, RNode{69446, 69456, RTip{}, RTip{}}, RNode{69633, 69633, RTip{}, RTip{}}}

def t64_3278() -> RT:
  RNode{69744, 69744, RTip{}, RNode{69747, 69748, RTip{}, RTip{}}}

def t64_3279() -> RT:
  RNode{69817, 69818, RNode{69811, 69814, RTip{}, RTip{}}, RNode{69821, 69821, RTip{}, RTip{}}}

def t64_3280() -> RT:
  RNode{69837, 69837, RTip{}, RNode{69888, 69890, RTip{}, RTip{}}}

def t64_3281() -> RT:
  RNode{70003, 70003, RNode{69933, 69940, RTip{}, RTip{}}, RNode{70016, 70017, RTip{}, RTip{}}}

def t64_3282() -> RT:
  RNode{70089, 70092, RTip{}, RNode{70095, 70095, RTip{}, RTip{}}}

def t64_3283() -> RT:
  RNode{70198, 70199, RNode{70196, 70196, RTip{}, RTip{}}, RNode{70206, 70206, RTip{}, RTip{}}}

def t64_3284() -> RT:
  RNode{70371, 70378, RNode{70367, 70367, RTip{}, RTip{}}, RNode{70400, 70401, RTip{}, RTip{}}}

def t64_3285() -> RT:
  RNode{70502, 70508, RNode{70464, 70464, RTip{}, RTip{}}, RNode{70512, 70516, RTip{}, RTip{}}}

def t64_3269() -> RT:
  RNode{69688, 69702, RNode{68101, 68102, RNode{66045, 66045, RNode{65392, 65392, t64_3270(), t64_3271()}, RNode{67456, 67461, t64_3272(), t64_3273()}}, RNode{68969, 68973, RNode{68159, 68159, t64_3274(), t64_3275()}, RNode{69372, 69375, t64_3276(), t64_3277()}}}, RNode{70070, 70078, RNode{69826, 69826, RNode{69759, 69761, t64_3278(), t64_3279()}, RNode{69927, 69931, t64_3280(), t64_3281()}}, RNode{70209, 70209, RNode{70191, 70193, t64_3282(), t64_3283()}, RNode{70459, 70460, t64_3284(), t64_3285()}}}}

def t64_3287() -> RT:
  RNode{70606, 70606, RTip{}, RNode{70608, 70608, RTip{}, RTip{}}}

def t64_3288() -> RT:
  RNode{70712, 70719, RNode{70625, 70626, RTip{}, RTip{}}, RNode{70722, 70724, RTip{}, RTip{}}}

def t64_3289() -> RT:
  RNode{70750, 70750, RTip{}, RNode{70835, 70840, RTip{}, RTip{}}}

def t64_3290() -> RT:
  RNode{70850, 70851, RNode{70847, 70848, RTip{}, RTip{}}, RNode{71090, 71093, RTip{}, RTip{}}}

def t64_3291() -> RT:
  RNode{71103, 71104, RTip{}, RNode{71132, 71133, RTip{}, RTip{}}}

def t64_3292() -> RT:
  RNode{71231, 71232, RNode{71229, 71229, RTip{}, RTip{}}, RNode{71339, 71339, RTip{}, RTip{}}}

def t64_3293() -> RT:
  RNode{71344, 71349, RTip{}, RNode{71351, 71351, RTip{}, RTip{}}}

def t64_3294() -> RT:
  RNode{71458, 71461, RNode{71455, 71455, RTip{}, RTip{}}, RNode{71463, 71467, RTip{}, RTip{}}}

def t64_3295() -> RT:
  RNode{71737, 71738, RTip{}, RNode{71995, 71996, RTip{}, RTip{}}}

def t64_3296() -> RT:
  RNode{72148, 72151, RNode{72003, 72003, RTip{}, RTip{}}, RNode{72154, 72155, RTip{}, RTip{}}}

def t64_3297() -> RT:
  RNode{72193, 72202, RTip{}, RNode{72243, 72248, RTip{}, RTip{}}}

def t64_3298() -> RT:
  RNode{72273, 72278, RNode{72263, 72263, RTip{}, RTip{}}, RNode{72281, 72283, RTip{}, RTip{}}}

def t64_3299() -> RT:
  RNode{72344, 72345, RTip{}, RNode{72752, 72758, RTip{}, RTip{}}}

def t64_3300() -> RT:
  RNode{72850, 72871, RNode{72767, 72767, RTip{}, RTip{}}, RNode{72874, 72880, RTip{}, RTip{}}}

def t64_3301() -> RT:
  RNode{73009, 73014, RNode{72885, 72886, RTip{}, RTip{}}, RNode{73018, 73018, RTip{}, RTip{}}}

def t64_3302() -> RT:
  RNode{73031, 73031, RNode{73023, 73029, RTip{}, RTip{}}, RNode{73104, 73105, RTip{}, RTip{}}}

def t64_3286() -> RT:
  RNode{71727, 71735, RNode{71100, 71101, RNode{70726, 70726, RNode{70610, 70610, t64_3287(), t64_3288()}, RNode{70842, 70842, t64_3289(), t64_3290()}}, RNode{71341, 71341, RNode{71219, 71226, t64_3291(), t64_3292()}, RNode{71453, 71453, t64_3293(), t64_3294()}}}, RNode{72330, 72342, RNode{72160, 72160, RNode{71998, 71998, t64_3295(), t64_3296()}, RNode{72251, 72254, t64_3297(), t64_3298()}}, RNode{72882, 72883, RNode{72760, 72765, t64_3299(), t64_3300()}, RNode{73020, 73021, t64_3301(), t64_3302()}}}}

def t64_3304() -> RT:
  RNode{73111, 73111, RTip{}, RNode{73459, 73460, RTip{}, RTip{}}}

def t64_3305() -> RT:
  RNode{73536, 73536, RNode{73526, 73530, RTip{}, RTip{}}, RNode{73538, 73538, RTip{}, RTip{}}}

def t64_3306() -> RT:
  RNode{78896, 78912, RTip{}, RNode{78919, 78933, RTip{}, RTip{}}}

def t64_3307() -> RT:
  RNode{92912, 92916, RNode{90413, 90415, RTip{}, RTip{}}, RNode{92976, 92982, RTip{}, RTip{}}}

def t64_3308() -> RT:
  RNode{93504, 93506, RTip{}, RNode{93547, 93548, RTip{}, RTip{}}}

def t64_3309() -> RT:
  RNode{94176, 94177, RNode{94095, 94111, RTip{}, RTip{}}, RNode{94179, 94180, RTip{}, RTip{}}}

def t64_3310() -> RT:
  RNode{110581, 110587, RTip{}, RNode{110589, 110590, RTip{}, RTip{}}}

def t64_3311() -> RT:
  RNode{118528, 118573, RNode{113824, 113827, RTip{}, RTip{}}, RNode{118576, 118598, RTip{}, RTip{}}}

def t64_3312() -> RT:
  RNode{119155, 119170, RTip{}, RNode{119173, 119179, RTip{}, RTip{}}}

def t64_3313() -> RT:
  RNode{121344, 121398, RNode{119362, 119364, RTip{}, RTip{}}, RNode{121403, 121452, RTip{}, RTip{}}}

def t64_3314() -> RT:
  RNode{121476, 121476, RTip{}, RNode{121499, 121503, RTip{}, RTip{}}}

def t64_3315() -> RT:
  RNode{122888, 122904, RNode{122880, 122886, RTip{}, RTip{}}, RNode{122907, 122913, RTip{}, RTip{}}}

def t64_3316() -> RT:
  RNode{122918, 122922, RTip{}, RNode{122928, 122989, RTip{}, RTip{}}}

def t64_3317() -> RT:
  RNode{123566, 123566, RNode{123184, 123197, RTip{}, RTip{}}, RNode{123628, 123631, RTip{}, RTip{}}}

def t64_3318() -> RT:
  RNode{125136, 125142, RNode{124398, 124399, RTip{}, RTip{}}, RNode{125252, 125259, RTip{}, RTip{}}}

def t64_3319() -> RT:
  RNode{917536, 917631, RNode{917505, 917505, RTip{}, RTip{}}, RNode{917760, 917999, RTip{}, RTip{}}}

def t64_3303() -> RT:
  RNode{119143, 119145, RNode{92992, 92995, RNode{73562, 73562, RNode{73472, 73473, t64_3304(), t64_3305()}, RNode{90398, 90409, t64_3306(), t64_3307()}}, RNode{110576, 110579, RNode{94031, 94031, t64_3308(), t64_3309()}, RNode{113821, 113822, t64_3310(), t64_3311()}}}, RNode{122915, 122916, RNode{121461, 121461, RNode{119210, 119213, t64_3312(), t64_3313()}, RNode{121505, 121519, t64_3314(), t64_3315()}}, RNode{124139, 124143, RNode{123023, 123023, t64_3316(), t64_3317()}, RNode{127995, 127999, t64_3318(), t64_3319()}}}}

def t64() -> RT:
  RNode{42612, 42621, RNode{3782, 3782, RNode{2497, 2500, t64_3184(), t64_3201()}, RNode{6966, 6970, t64_3218(), t64_3235()}}, RNode{70587, 70592, RNode{65306, 65306, t64_3252(), t64_3269()}, RNode{73109, 73109, t64_3286(), t64_3303()}}}

def t64ia() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def t64na() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def up_64(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t64(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t64(), False{}, t64ia(), RTip{}}
        case True{}:
          UP{t64(), True{}, t64na(), RTip{}}

# \p{Default_Ignorable_Code_Point}: 17 ranges
def t65_3320() -> RT:
  RNode{173, 173, RTip{}, RTip{}}

def t65_3321() -> RT:
  RNode{1564, 1564, RTip{}, RTip{}}

def t65_3322() -> RT:
  RNode{6068, 6069, RTip{}, RTip{}}

def t65_3323() -> RT:
  RNode{8203, 8207, RTip{}, RNode{8234, 8238, RTip{}, RTip{}}}

def t65_3324() -> RT:
  RNode{12644, 12644, RTip{}, RTip{}}

def t65_3325() -> RT:
  RNode{65279, 65279, RTip{}, RTip{}}

def t65_3326() -> RT:
  RNode{65520, 65528, RTip{}, RTip{}}

def t65_3327() -> RT:
  RNode{119155, 119162, RTip{}, RNode{917504, 921599, RTip{}, RTip{}}}

def t65() -> RT:
  RNode{8288, 8303, RNode{4447, 4448, RNode{847, 847, t65_3320(), t65_3321()}, RNode{6155, 6159, t65_3322(), t65_3323()}}, RNode{65440, 65440, RNode{65024, 65039, t65_3324(), t65_3325()}, RNode{113824, 113827, t65_3326(), t65_3327()}}}

def up_65(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t65(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t65(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t65(), True{}, RTip{}, RTip{}}

# \p{Variation_Selector}: 4 ranges
def t66() -> RT:
  RNode{6159, 6159, RNode{6155, 6157, RTip{}, RTip{}}, RNode{65024, 65039, RTip{}, RNode{917760, 917999, RTip{}, RTip{}}}}

def up_66(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t66(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t66(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t66(), True{}, RTip{}, RTip{}}

# \p{Join_Control}: 1 ranges
def t67() -> RT:
  RNode{8204, 8205, RTip{}, RTip{}}

def up_67(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t67(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t67(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t67(), True{}, RTip{}, RTip{}}

# \p{Noncharacter_Code_Point}: 18 ranges
def t68_3328() -> RT:
  RNode{64976, 65007, RTip{}, RTip{}}

def t68_3329() -> RT:
  RNode{131070, 131071, RTip{}, RTip{}}

def t68_3330() -> RT:
  RNode{262142, 262143, RTip{}, RTip{}}

def t68_3331() -> RT:
  RNode{393214, 393215, RTip{}, RNode{458750, 458751, RTip{}, RTip{}}}

def t68_3332() -> RT:
  RNode{589822, 589823, RTip{}, RTip{}}

def t68_3333() -> RT:
  RNode{720894, 720895, RTip{}, RNode{786430, 786431, RTip{}, RTip{}}}

def t68_3334() -> RT:
  RNode{917502, 917503, RTip{}, RTip{}}

def t68_3335() -> RT:
  RNode{1048574, 1048575, RTip{}, RNode{1114110, 1114111, RTip{}, RTip{}}}

def t68() -> RT:
  RNode{524286, 524287, RNode{196606, 196607, RNode{65534, 65535, t68_3328(), t68_3329()}, RNode{327678, 327679, t68_3330(), t68_3331()}}, RNode{851966, 851967, RNode{655358, 655359, t68_3332(), t68_3333()}, RNode{983038, 983039, t68_3334(), t68_3335()}}}

def up_68(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t68(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t68(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t68(), True{}, RTip{}, RTip{}}

# \p{Pattern_White_Space}: 5 ranges
def t69() -> RT:
  RNode{133, 133, RNode{9, 13, RTip{}, RNode{32, 32, RTip{}, RTip{}}}, RNode{8206, 8207, RTip{}, RNode{8232, 8233, RTip{}, RTip{}}}}

def up_69(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t69(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t69(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t69(), True{}, RTip{}, RTip{}}

# \p{Pattern_Syntax}: 28 ranges
def t70_3336() -> RT:
  RNode{33, 47, RTip{}, RNode{58, 64, RTip{}, RTip{}}}

def t70_3337() -> RT:
  RNode{123, 126, RNode{96, 96, RTip{}, RTip{}}, RNode{161, 167, RTip{}, RTip{}}}

def t70_3338() -> RT:
  RNode{171, 172, RTip{}, RNode{174, 174, RTip{}, RTip{}}}

def t70_3339() -> RT:
  RNode{187, 187, RNode{182, 182, RTip{}, RTip{}}, RNode{191, 191, RTip{}, RTip{}}}

def t70_3340() -> RT:
  RNode{247, 247, RTip{}, RNode{8208, 8231, RTip{}, RTip{}}}

def t70_3341() -> RT:
  RNode{8277, 8286, RNode{8257, 8275, RTip{}, RTip{}}, RNode{8592, 9311, RTip{}, RTip{}}}

def t70_3342() -> RT:
  RNode{11776, 11903, RNode{10132, 11263, RTip{}, RTip{}}, RNode{12289, 12291, RTip{}, RTip{}}}

def t70_3343() -> RT:
  RNode{64830, 64831, RNode{12336, 12336, RTip{}, RTip{}}, RNode{65093, 65094, RTip{}, RTip{}}}

def t70() -> RT:
  RNode{215, 215, RNode{169, 169, RNode{91, 94, t70_3336(), t70_3337()}, RNode{176, 177, t70_3338(), t70_3339()}}, RNode{9472, 10101, RNode{8240, 8254, t70_3340(), t70_3341()}, RNode{12296, 12320, t70_3342(), t70_3343()}}}

def up_70(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t70(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t70(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t70(), True{}, RTip{}, RTip{}}

# \p{Quotation_Mark}: 13 ranges
def t71_3344() -> RT:
  RNode{39, 39, RTip{}, RTip{}}

def t71_3345() -> RT:
  RNode{187, 187, RTip{}, RTip{}}

def t71_3346() -> RT:
  RNode{8249, 8250, RTip{}, RTip{}}

def t71_3347() -> RT:
  RNode{12317, 12319, RTip{}, RTip{}}

def t71_3348() -> RT:
  RNode{65282, 65282, RTip{}, RTip{}}

def t71_3349() -> RT:
  RNode{65378, 65379, RTip{}, RTip{}}

def t71() -> RT:
  RNode{11842, 11842, RNode{171, 171, RNode{34, 34, RTip{}, t71_3344()}, RNode{8216, 8223, t71_3345(), t71_3346()}}, RNode{65089, 65092, RNode{12300, 12303, RTip{}, t71_3347()}, RNode{65287, 65287, t71_3348(), t71_3349()}}}

def up_71(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t71(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t71(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t71(), True{}, RTip{}, RTip{}}

# \p{Terminal_Punctuation}: 116 ranges
def t72_3350() -> RT:
  RNode{903, 903, RNode{46, 46, RNode{33, 33, RTip{}, RNode{44, 44, RTip{}, RTip{}}}, RNode{63, 63, RNode{58, 59, RTip{}, RTip{}}, RNode{894, 894, RTip{}, RTip{}}}}, RNode{1548, 1548, RNode{1417, 1417, RTip{}, RNode{1475, 1475, RTip{}, RTip{}}}, RNode{1565, 1567, RNode{1563, 1563, RTip{}, RTip{}}, RNode{1748, 1748, RTip{}, RTip{}}}}}

def t72_3351() -> RT:
  RNode{3674, 3675, RNode{2096, 2101, RNode{1804, 1804, RTip{}, RNode{2040, 2041, RTip{}, RTip{}}}, RNode{2142, 2142, RNode{2103, 2110, RTip{}, RTip{}}, RNode{2404, 2405, RTip{}, RTip{}}}}, RNode{4961, 4968, RNode{3853, 3858, RNode{3848, 3848, RTip{}, RTip{}}, RNode{4170, 4171, RTip{}, RTip{}}}, RNode{5867, 5869, RNode{5742, 5742, RTip{}, RTip{}}, RNode{5941, 5942, RTip{}, RTip{}}}}}

def t72_3352() -> RT:
  RNode{7002, 7003, RNode{6152, 6153, RNode{6106, 6106, RTip{}, RNode{6146, 6149, RTip{}, RTip{}}}, RNode{6824, 6827, RNode{6468, 6469, RTip{}, RTip{}}, RNode{6990, 6991, RTip{}, RTip{}}}}, RNode{7227, 7231, RNode{7005, 7007, RTip{}, RNode{7037, 7039, RTip{}, RTip{}}}, RNode{8228, 8228, RNode{7294, 7295, RTip{}, RTip{}}, RNode{8252, 8253, RTip{}, RTip{}}}}}

def t72_3353() -> RT:
  RNode{11859, 11860, RNode{11836, 11836, RNode{11513, 11515, RTip{}, RNode{11822, 11822, RTip{}, RTip{}}}, RNode{11852, 11852, RNode{11841, 11841, RTip{}, RTip{}}, RNode{11854, 11855, RTip{}, RTip{}}}}, RNode{42739, 42743, RNode{42238, 42239, RNode{12289, 12290, RTip{}, RTip{}}, RNode{42509, 42511, RTip{}, RTip{}}}, RNode{43214, 43215, RNode{43126, 43127, RTip{}, RTip{}}, RNode{43311, 43311, RTip{}, RTip{}}}}}

def t72_3354() -> RT:
  RNode{65104, 65106, RNode{43760, 43761, RNode{43613, 43615, RTip{}, RNode{43743, 43743, RTip{}, RTip{}}}, RNode{65042, 65042, RNode{44011, 44011, RTip{}, RTip{}}, RNode{65045, 65046, RTip{}, RTip{}}}}, RNode{65292, 65292, RNode{65108, 65111, RTip{}, RNode{65281, 65281, RTip{}, RTip{}}}, RNode{65306, 65307, RNode{65294, 65294, RTip{}, RTip{}}, RNode{65311, 65311, RTip{}, RTip{}}}}}

def t72_3355() -> RT:
  RNode{68336, 68341, RNode{66512, 66512, RNode{65380, 65380, RTip{}, RNode{66463, 66463, RTip{}, RTip{}}}, RNode{67871, 67871, RNode{67671, 67671, RTip{}, RTip{}}, RNode{68182, 68183, RTip{}, RTip{}}}}, RNode{69510, 69513, RNode{68505, 68508, RNode{68410, 68415, RTip{}, RTip{}}, RNode{69461, 69465, RTip{}, RTip{}}}, RNode{69822, 69825, RNode{69703, 69709, RTip{}, RTip{}}, RNode{69953, 69955, RTip{}, RTip{}}}}}

def t72_3356() -> RT:
  RNode{70746, 70747, RNode{70200, 70204, RNode{70093, 70093, RTip{}, RNode{70110, 70111, RTip{}, RTip{}}}, RNode{70612, 70613, RNode{70313, 70313, RTip{}, RTip{}}, RNode{70731, 70733, RTip{}, RTip{}}}}, RNode{71484, 71486, RNode{71113, 71127, RNode{71106, 71109, RTip{}, RTip{}}, RNode{71233, 71234, RTip{}, RTip{}}}, RNode{72006, 72006, RNode{72004, 72004, RTip{}, RTip{}}, RNode{72258, 72259, RTip{}, RTip{}}}}}

def t72_3357() -> RT:
  RNode{92782, 92783, RNode{72817, 72817, RNode{72353, 72354, RTip{}, RNode{72769, 72771, RTip{}, RTip{}}}, RNode{73539, 73540, RNode{73463, 73464, RTip{}, RTip{}}, RNode{74864, 74868, RTip{}, RTip{}}}}, RNode{93550, 93551, RNode{92983, 92985, RNode{92917, 92917, RTip{}, RTip{}}, RNode{92996, 92996, RTip{}, RTip{}}}, RNode{113823, 113823, RNode{93847, 93848, RTip{}, RTip{}}, RNode{121479, 121482, RTip{}, RTip{}}}}}

def t72() -> RT:
  RNode{43463, 43465, RNode{6100, 6102, RNode{1792, 1802, t72_3350(), t72_3351()}, RNode{8263, 8265, t72_3352(), t72_3353()}}, RNode{70085, 70086, RNode{65377, 65377, t72_3354(), t72_3355()}, RNode{72347, 72348, t72_3356(), t72_3357()}}}

def up_72(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t72(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t72(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t72(), True{}, RTip{}, RTip{}}

# \p{Sentence_Terminal}: 88 ranges
def t73_3358() -> RT:
  RNode{1565, 1567, RNode{46, 46, RNode{33, 33, RTip{}, RTip{}}, RNode{63, 63, RTip{}, RNode{1417, 1417, RTip{}, RTip{}}}}, RNode{2041, 2041, RNode{1748, 1748, RTip{}, RNode{1792, 1794, RTip{}, RTip{}}}, RNode{2103, 2103, RTip{}, RNode{2105, 2105, RTip{}, RTip{}}}}}

def t73_3359() -> RT:
  RNode{5742, 5742, RNode{4170, 4171, RNode{2404, 2405, RTip{}, RTip{}}, RNode{4962, 4962, RTip{}, RNode{4967, 4968, RTip{}, RTip{}}}}, RNode{6147, 6147, RNode{5941, 5942, RTip{}, RNode{6100, 6101, RTip{}, RTip{}}}, RNode{6153, 6153, RTip{}, RNode{6468, 6469, RTip{}, RTip{}}}}}

def t73_3360() -> RT:
  RNode{7227, 7228, RNode{7002, 7003, RNode{6990, 6991, RTip{}, RTip{}}, RNode{7006, 7007, RTip{}, RNode{7037, 7039, RTip{}, RTip{}}}}, RNode{8252, 8253, RNode{7294, 7295, RTip{}, RNode{8228, 8228, RTip{}, RTip{}}}, RNode{8263, 8265, RTip{}, RNode{11513, 11515, RTip{}, RTip{}}}}}

def t73_3361() -> RT:
  RNode{42510, 42511, RNode{11859, 11860, RNode{11836, 11836, RTip{}, RTip{}}, RNode{12290, 12290, RTip{}, RNode{42239, 42239, RTip{}, RTip{}}}}, RNode{43126, 43127, RNode{42739, 42739, RTip{}, RNode{42743, 42743, RTip{}, RTip{}}}, RNode{43214, 43215, RTip{}, RNode{43311, 43311, RTip{}, RTip{}}}}}

def t73_3362() -> RT:
  RNode{65045, 65046, RNode{43760, 43761, RNode{43613, 43615, RTip{}, RTip{}}, RNode{44011, 44011, RTip{}, RNode{65042, 65042, RTip{}, RTip{}}}}, RNode{65281, 65281, RNode{65106, 65106, RTip{}, RNode{65110, 65111, RTip{}, RTip{}}}, RNode{65294, 65294, RTip{}, RNode{65311, 65311, RTip{}, RTip{}}}}}

def t73_3363() -> RT:
  RNode{69822, 69825, RNode{69461, 69465, RNode{68182, 68183, RTip{}, RTip{}}, RNode{69510, 69513, RTip{}, RNode{69703, 69704, RTip{}, RTip{}}}}, RNode{70093, 70093, RNode{69953, 69955, RTip{}, RNode{70085, 70086, RTip{}, RTip{}}}, RNode{70110, 70111, RTip{}, RNode{70200, 70201, RTip{}, RTip{}}}}}

def t73_3364() -> RT:
  RNode{71113, 71127, RNode{70612, 70613, RNode{70313, 70313, RTip{}, RTip{}}, RNode{70731, 70732, RTip{}, RNode{71106, 71107, RTip{}, RTip{}}}}, RNode{72004, 72004, RNode{71233, 71234, RTip{}, RNode{71484, 71486, RTip{}, RTip{}}}, RNode{72006, 72006, RTip{}, RNode{72258, 72259, RTip{}, RTip{}}}}}

def t73_3365() -> RT:
  RNode{92983, 92984, RNode{73539, 73540, RNode{72769, 72770, RTip{}, RNode{73463, 73464, RTip{}, RTip{}}}, RNode{92782, 92783, RTip{}, RNode{92917, 92917, RTip{}, RTip{}}}}, RNode{93848, 93848, RNode{92996, 92996, RTip{}, RNode{93550, 93551, RTip{}, RTip{}}}, RNode{113823, 113823, RTip{}, RNode{121480, 121480, RTip{}, RTip{}}}}}

def t73() -> RT:
  RNode{43464, 43465, RNode{6824, 6827, RNode{2109, 2110, t73_3358(), t73_3359()}, RNode{11822, 11822, t73_3360(), t73_3361()}}, RNode{70203, 70204, RNode{65377, 65377, t73_3362(), t73_3363()}, RNode{72347, 72348, t73_3364(), t73_3365()}}}

def up_73(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t73(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t73(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t73(), True{}, RTip{}, RTip{}}

# \p{Extender}: 41 ranges
def t74_3366() -> RT:
  RNode{720, 721, RNode{183, 183, RTip{}, RTip{}}, RNode{1600, 1600, RTip{}, RNode{2042, 2042, RTip{}, RTip{}}}}

def t74_3367() -> RT:
  RNode{2901, 2901, RNode{2811, 2811, RTip{}, RTip{}}, RNode{3654, 3654, RTip{}, RNode{3782, 3782, RTip{}, RTip{}}}}

def t74_3368() -> RT:
  RNode{6823, 6823, RNode{6211, 6211, RTip{}, RTip{}}, RNode{7222, 7222, RTip{}, RNode{7291, 7291, RTip{}, RTip{}}}}

def t74_3369() -> RT:
  RNode{12540, 12542, RNode{12337, 12341, RTip{}, RNode{12445, 12446, RTip{}, RTip{}}}, RNode{40981, 40981, RTip{}, RNode{42508, 42508, RTip{}, RTip{}}}}

def t74_3370() -> RT:
  RNode{43632, 43632, RNode{43494, 43494, RTip{}, RTip{}}, RNode{43741, 43741, RTip{}, RNode{43763, 43764, RTip{}, RTip{}}}}

def t74_3371() -> RT:
  RNode{68942, 68942, RNode{67457, 67458, RTip{}, RTip{}}, RNode{68970, 68970, RTip{}, RNode{68975, 68975, RTip{}, RTip{}}}}

def t74_3372() -> RT:
  RNode{70610, 70611, RNode{70493, 70493, RTip{}, RTip{}}, RNode{71110, 71112, RTip{}, RNode{72344, 72344, RTip{}, RTip{}}}}

def t74_3373() -> RT:
  RNode{123196, 123197, RNode{94176, 94177, RTip{}, RNode{94179, 94179, RTip{}, RTip{}}}, RNode{124399, 124399, RTip{}, RNode{125252, 125254, RTip{}, RTip{}}}}

def t74() -> RT:
  RNode{43471, 43471, RNode{6154, 6154, RNode{2673, 2673, t74_3366(), t74_3367()}, RNode{12293, 12293, t74_3368(), t74_3369()}}, RNode{70199, 70199, RNode{65392, 65392, t74_3370(), t74_3371()}, RNode{92994, 92995, t74_3372(), t74_3373()}}}

def up_74(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t74(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t74(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t74(), True{}, RTip{}, RTip{}}

# \p{Script=Latin}: 39 ranges
def t75_3374() -> RT:
  RNode{97, 122, RNode{65, 90, RTip{}, RTip{}}, RNode{170, 170, RTip{}, RNode{186, 186, RTip{}, RTip{}}}}

def t75_3375() -> RT:
  RNode{248, 696, RNode{216, 246, RTip{}, RTip{}}, RNode{736, 740, RTip{}, RNode{7424, 7461, RTip{}, RTip{}}}}

def t75_3376() -> RT:
  RNode{7531, 7543, RNode{7522, 7525, RTip{}, RTip{}}, RNode{7545, 7614, RTip{}, RNode{7680, 7935, RTip{}, RTip{}}}}

def t75_3377() -> RT:
  RNode{8336, 8348, RNode{8319, 8319, RTip{}, RTip{}}, RNode{8490, 8491, RTip{}, RNode{8498, 8498, RTip{}, RTip{}}}}

def t75_3378() -> RT:
  RNode{11360, 11391, RNode{8544, 8584, RTip{}, RTip{}}, RNode{42786, 42887, RTip{}, RNode{42891, 42957, RTip{}, RTip{}}}}

def t75_3379() -> RT:
  RNode{42965, 42972, RNode{42963, 42963, RTip{}, RTip{}}, RNode{42994, 43007, RTip{}, RNode{43824, 43866, RTip{}, RTip{}}}}

def t75_3380() -> RT:
  RNode{64256, 64262, RNode{43878, 43881, RTip{}, RTip{}}, RNode{65313, 65338, RTip{}, RNode{65345, 65370, RTip{}, RTip{}}}}

def t75_3381() -> RT:
  RNode{67506, 67514, RNode{67463, 67504, RTip{}, RTip{}}, RNode{122624, 122654, RTip{}, RNode{122661, 122666, RTip{}, RTip{}}}}

def t75() -> RT:
  RNode{8526, 8526, RNode{7468, 7516, RNode{192, 214, t75_3374(), t75_3375()}, RNode{8305, 8305, t75_3376(), t75_3377()}}, RNode{43868, 43876, RNode{42960, 42961, t75_3378(), t75_3379()}, RNode{67456, 67461, t75_3380(), t75_3381()}}}

def up_75(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t75(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t75(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t75(), True{}, RTip{}, RTip{}}

# \p{Script=Greek}: 36 ranges
def t76_3382() -> RT:
  RNode{885, 887, RNode{880, 883, RTip{}, RTip{}}, RNode{890, 893, RTip{}, RTip{}}}

def t76_3383() -> RT:
  RNode{902, 902, RNode{900, 900, RTip{}, RTip{}}, RNode{904, 906, RTip{}, RNode{908, 908, RTip{}, RTip{}}}}

def t76_3384() -> RT:
  RNode{1008, 1023, RNode{931, 993, RTip{}, RTip{}}, RNode{7462, 7466, RTip{}, RTip{}}}

def t76_3385() -> RT:
  RNode{7615, 7615, RNode{7526, 7530, RTip{}, RTip{}}, RNode{7936, 7957, RTip{}, RNode{7960, 7965, RTip{}, RTip{}}}}

def t76_3386() -> RT:
  RNode{8016, 8023, RNode{8008, 8013, RTip{}, RTip{}}, RNode{8025, 8025, RTip{}, RTip{}}}

def t76_3387() -> RT:
  RNode{8031, 8061, RNode{8029, 8029, RTip{}, RTip{}}, RNode{8064, 8116, RTip{}, RNode{8118, 8132, RTip{}, RTip{}}}}

def t76_3388() -> RT:
  RNode{8157, 8175, RNode{8150, 8155, RTip{}, RTip{}}, RNode{8178, 8180, RTip{}, RNode{8182, 8190, RTip{}, RTip{}}}}

def t76_3389() -> RT:
  RNode{65856, 65934, RNode{43877, 43877, RTip{}, RTip{}}, RNode{65952, 65952, RTip{}, RNode{119296, 119365, RTip{}, RTip{}}}}

def t76() -> RT:
  RNode{7968, 8005, RNode{910, 929, RNode{895, 895, t76_3382(), t76_3383()}, RNode{7517, 7521, t76_3384(), t76_3385()}}, RNode{8134, 8147, RNode{8027, 8027, t76_3386(), t76_3387()}, RNode{8486, 8486, t76_3388(), t76_3389()}}}

def t76ia() -> RT:
  RNode{181, 181, RTip{}, RNode{837, 837, RTip{}, RTip{}}}

def t76na() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RNode{924, 924, RTip{}, RTip{}}}, RNode{956, 956, RTip{}, RNode{8126, 8126, RTip{}, RTip{}}}}

def up_76(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t76(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t76(), False{}, t76ia(), RTip{}}
        case True{}:
          UP{t76(), True{}, t76na(), RTip{}}

# \p{Script=Cyrillic}: 10 ranges
def t77_3390() -> RT:
  RNode{7467, 7467, RTip{}, RTip{}}

def t77_3391() -> RT:
  RNode{42560, 42655, RTip{}, RTip{}}

def t77_3392() -> RT:
  RNode{123023, 123023, RTip{}, RTip{}}

def t77() -> RT:
  RNode{7544, 7544, RNode{1159, 1327, RNode{1024, 1156, RTip{}, RTip{}}, RNode{7296, 7306, RTip{}, t77_3390()}}, RNode{65070, 65071, RNode{11744, 11775, RTip{}, t77_3391()}, RNode{122928, 122989, RTip{}, t77_3392()}}}

def up_77(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t77(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t77(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t77(), True{}, RTip{}, RTip{}}

# \p{Script=Armenian}: 4 ranges
def t78() -> RT:
  RNode{1369, 1418, RNode{1329, 1366, RTip{}, RTip{}}, RNode{1421, 1423, RTip{}, RNode{64275, 64279, RTip{}, RTip{}}}}

def up_78(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t78(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t78(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t78(), True{}, RTip{}, RTip{}}

# \p{Script=Hebrew}: 9 ranges
def t79_3393() -> RT:
  RNode{64285, 64310, RTip{}, RTip{}}

def t79_3394() -> RT:
  RNode{64326, 64335, RTip{}, RTip{}}

def t79() -> RT:
  RNode{64312, 64316, RNode{1488, 1514, RNode{1425, 1479, RTip{}, RTip{}}, RNode{1519, 1524, RTip{}, t79_3393()}}, RNode{64320, 64321, RNode{64318, 64318, RTip{}, RTip{}}, RNode{64323, 64324, RTip{}, t79_3394()}}}

def up_79(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t79(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t79(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t79(), True{}, RTip{}, RTip{}}

# \p{Script=Arabic}: 59 ranges
def t80_3395() -> RT:
  RNode{1549, 1562, RNode{1536, 1540, RTip{}, RNode{1542, 1547, RTip{}, RTip{}}}, RNode{1568, 1599, RNode{1564, 1566, RTip{}, RTip{}}, RNode{1601, 1610, RTip{}, RTip{}}}}

def t80_3396() -> RT:
  RNode{2160, 2190, RNode{1758, 1791, RNode{1649, 1756, RTip{}, RTip{}}, RNode{1872, 1919, RTip{}, RTip{}}}, RNode{2199, 2273, RNode{2192, 2193, RTip{}, RTip{}}, RNode{2275, 2303, RTip{}, RTip{}}}}

def t80_3397() -> RT:
  RNode{64914, 64967, RNode{64467, 64829, RTip{}, RNode{64832, 64911, RTip{}, RTip{}}}, RNode{65008, 65023, RNode{64975, 64975, RTip{}, RTip{}}, RNode{65136, 65140, RTip{}, RTip{}}}}

def t80_3398() -> RT:
  RNode{126464, 126467, RNode{69314, 69316, RNode{69216, 69246, RTip{}, RTip{}}, RNode{69372, 69375, RTip{}, RTip{}}}, RNode{126497, 126498, RNode{126469, 126495, RTip{}, RTip{}}, RNode{126500, 126500, RTip{}, RTip{}}}}

def t80_3399() -> RT:
  RNode{126521, 126521, RNode{126505, 126514, RTip{}, RNode{126516, 126519, RTip{}, RTip{}}}, RNode{126530, 126530, RNode{126523, 126523, RTip{}, RTip{}}, RNode{126535, 126535, RTip{}, RTip{}}}}

def t80_3400() -> RT:
  RNode{126548, 126548, RNode{126541, 126543, RNode{126539, 126539, RTip{}, RTip{}}, RNode{126545, 126546, RTip{}, RTip{}}}, RNode{126553, 126553, RNode{126551, 126551, RTip{}, RTip{}}, RNode{126555, 126555, RTip{}, RTip{}}}}

def t80_3401() -> RT:
  RNode{126564, 126564, RNode{126559, 126559, RTip{}, RNode{126561, 126562, RTip{}, RTip{}}}, RNode{126572, 126578, RNode{126567, 126570, RTip{}, RTip{}}, RNode{126580, 126583, RTip{}, RTip{}}}}

def t80_3402() -> RT:
  RNode{126625, 126627, RNode{126592, 126601, RNode{126590, 126590, RTip{}, RTip{}}, RNode{126603, 126619, RTip{}, RTip{}}}, RNode{126635, 126651, RNode{126629, 126633, RTip{}, RTip{}}, RNode{126704, 126705, RTip{}, RTip{}}}}

def t80() -> RT:
  RNode{126503, 126503, RNode{64336, 64450, RNode{1622, 1647, t80_3395(), t80_3396()}, RNode{65142, 65276, t80_3397(), t80_3398()}}, RNode{126557, 126557, RNode{126537, 126537, t80_3399(), t80_3400()}, RNode{126585, 126588, t80_3401(), t80_3402()}}}

def up_80(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t80(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t80(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t80(), True{}, RTip{}, RTip{}}

# \p{Script=Devanagari}: 5 ranges
def t81() -> RT:
  RNode{2406, 2431, RNode{2304, 2384, RTip{}, RNode{2389, 2403, RTip{}, RTip{}}}, RNode{43232, 43263, RTip{}, RNode{72448, 72457, RTip{}, RTip{}}}}

def up_81(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t81(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t81(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t81(), True{}, RTip{}, RTip{}}

# \p{Script=Bengali}: 14 ranges
def t82_3403() -> RT:
  RNode{2437, 2444, RTip{}, RTip{}}

def t82_3404() -> RT:
  RNode{2451, 2472, RTip{}, RTip{}}

def t82_3405() -> RT:
  RNode{2482, 2482, RTip{}, RTip{}}

def t82_3406() -> RT:
  RNode{2492, 2500, RTip{}, RTip{}}

def t82_3407() -> RT:
  RNode{2507, 2510, RTip{}, RTip{}}

def t82_3408() -> RT:
  RNode{2524, 2525, RTip{}, RTip{}}

def t82_3409() -> RT:
  RNode{2534, 2558, RTip{}, RTip{}}

def t82() -> RT:
  RNode{2486, 2489, RNode{2447, 2448, RNode{2432, 2435, RTip{}, t82_3403()}, RNode{2474, 2480, t82_3404(), t82_3405()}}, RNode{2519, 2519, RNode{2503, 2504, t82_3406(), t82_3407()}, RNode{2527, 2531, t82_3408(), t82_3409()}}}

def up_82(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t82(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t82(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t82(), True{}, RTip{}, RTip{}}

# \p{Script=Tamil}: 18 ranges
def t83_3410() -> RT:
  RNode{2946, 2947, RTip{}, RTip{}}

def t83_3411() -> RT:
  RNode{2958, 2960, RTip{}, RTip{}}

def t83_3412() -> RT:
  RNode{2969, 2970, RTip{}, RTip{}}

def t83_3413() -> RT:
  RNode{2974, 2975, RTip{}, RNode{2979, 2980, RTip{}, RTip{}}}

def t83_3414() -> RT:
  RNode{2990, 3001, RTip{}, RTip{}}

def t83_3415() -> RT:
  RNode{3014, 3016, RTip{}, RNode{3018, 3021, RTip{}, RTip{}}}

def t83_3416() -> RT:
  RNode{3031, 3031, RTip{}, RTip{}}

def t83_3417() -> RT:
  RNode{73664, 73713, RTip{}, RNode{73727, 73727, RTip{}, RTip{}}}

def t83() -> RT:
  RNode{2984, 2986, RNode{2962, 2965, RNode{2949, 2954, t83_3410(), t83_3411()}, RNode{2972, 2972, t83_3412(), t83_3413()}}, RNode{3024, 3024, RNode{3006, 3010, t83_3414(), t83_3415()}, RNode{3046, 3066, t83_3416(), t83_3417()}}}

def up_83(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t83(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t83(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t83(), True{}, RTip{}, RTip{}}

# \p{Script=Thai}: 2 ranges
def t84() -> RT:
  RNode{3585, 3642, RTip{}, RNode{3648, 3675, RTip{}, RTip{}}}

def up_84(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t84(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t84(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t84(), True{}, RTip{}, RTip{}}

# \p{Script=Georgian}: 10 ranges
def t85_3418() -> RT:
  RNode{4304, 4346, RTip{}, RTip{}}

def t85_3419() -> RT:
  RNode{7357, 7359, RTip{}, RTip{}}

def t85_3420() -> RT:
  RNode{11565, 11565, RTip{}, RTip{}}

def t85() -> RT:
  RNode{4348, 4351, RNode{4295, 4295, RNode{4256, 4293, RTip{}, RTip{}}, RNode{4301, 4301, RTip{}, t85_3418()}}, RNode{11520, 11557, RNode{7312, 7354, RTip{}, t85_3419()}, RNode{11559, 11559, RTip{}, t85_3420()}}}

def up_85(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t85(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t85(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t85(), True{}, RTip{}, RTip{}}

# \p{Script=Hangul}: 14 ranges
def t86_3421() -> RT:
  RNode{12334, 12335, RTip{}, RTip{}}

def t86_3422() -> RT:
  RNode{12800, 12830, RTip{}, RTip{}}

def t86_3423() -> RT:
  RNode{43360, 43388, RTip{}, RTip{}}

def t86_3424() -> RT:
  RNode{55216, 55238, RTip{}, RTip{}}

def t86_3425() -> RT:
  RNode{65440, 65470, RTip{}, RTip{}}

def t86_3426() -> RT:
  RNode{65482, 65487, RTip{}, RTip{}}

def t86_3427() -> RT:
  RNode{65498, 65500, RTip{}, RTip{}}

def t86() -> RT:
  RNode{44032, 55203, RNode{12593, 12686, RNode{4352, 4607, RTip{}, t86_3421()}, RNode{12896, 12926, t86_3422(), t86_3423()}}, RNode{65474, 65479, RNode{55243, 55291, t86_3424(), t86_3425()}, RNode{65490, 65495, t86_3426(), t86_3427()}}}

def up_86(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t86(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t86(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t86(), True{}, RTip{}, RTip{}}

# \p{Script=Hiragana}: 6 ranges
def t87() -> RT:
  RNode{110593, 110879, RNode{12353, 12438, RTip{}, RNode{12445, 12447, RTip{}, RTip{}}}, RNode{110928, 110930, RNode{110898, 110898, RTip{}, RTip{}}, RNode{127488, 127488, RTip{}, RTip{}}}}

def up_87(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t87(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t87(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t87(), True{}, RTip{}, RTip{}}

# \p{Script=Katakana}: 14 ranges
def t88_3428() -> RT:
  RNode{12541, 12543, RTip{}, RTip{}}

def t88_3429() -> RT:
  RNode{13008, 13054, RTip{}, RTip{}}

def t88_3430() -> RT:
  RNode{65382, 65391, RTip{}, RTip{}}

def t88_3431() -> RT:
  RNode{110576, 110579, RTip{}, RTip{}}

def t88_3432() -> RT:
  RNode{110589, 110590, RTip{}, RTip{}}

def t88_3433() -> RT:
  RNode{110880, 110882, RTip{}, RTip{}}

def t88_3434() -> RT:
  RNode{110948, 110951, RTip{}, RTip{}}

def t88() -> RT:
  RNode{65393, 65437, RNode{12784, 12799, RNode{12449, 12538, RTip{}, t88_3428()}, RNode{13056, 13143, t88_3429(), t88_3430()}}, RNode{110592, 110592, RNode{110581, 110587, t88_3431(), t88_3432()}, RNode{110933, 110933, t88_3433(), t88_3434()}}}

def up_88(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t88(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t88(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t88(), True{}, RTip{}, RTip{}}

# \p{Script=Han}: 22 ranges
def t89_3435() -> RT:
  RNode{11904, 11929, RTip{}, RTip{}}

def t89_3436() -> RT:
  RNode{12032, 12245, RTip{}, RNode{12293, 12293, RTip{}, RTip{}}}

def t89_3437() -> RT:
  RNode{12321, 12329, RTip{}, RNode{12344, 12347, RTip{}, RTip{}}}

def t89_3438() -> RT:
  RNode{19968, 40959, RTip{}, RNode{63744, 64109, RTip{}, RTip{}}}

def t89_3439() -> RT:
  RNode{94178, 94179, RTip{}, RNode{94192, 94193, RTip{}, RTip{}}}

def t89_3440() -> RT:
  RNode{173824, 177977, RTip{}, RNode{177984, 178205, RTip{}, RTip{}}}

def t89_3441() -> RT:
  RNode{183984, 191456, RTip{}, RNode{191472, 192093, RTip{}, RTip{}}}

def t89_3442() -> RT:
  RNode{196608, 201546, RTip{}, RNode{201552, 205743, RTip{}, RTip{}}}

def t89() -> RT:
  RNode{64112, 64217, RNode{12295, 12295, RNode{11931, 12019, t89_3435(), t89_3436()}, RNode{13312, 19903, t89_3437(), t89_3438()}}, RNode{178208, 183969, RNode{131072, 173791, t89_3439(), t89_3440()}, RNode{194560, 195101, t89_3441(), t89_3442()}}}

def up_89(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t89(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t89(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t89(), True{}, RTip{}, RTip{}}

# \p{Script=Ethiopic}: 36 ranges
def t90_3443() -> RT:
  RNode{4682, 4685, RNode{4608, 4680, RTip{}, RTip{}}, RNode{4688, 4694, RTip{}, RTip{}}}

def t90_3444() -> RT:
  RNode{4704, 4744, RNode{4698, 4701, RTip{}, RTip{}}, RNode{4746, 4749, RTip{}, RNode{4752, 4784, RTip{}, RTip{}}}}

def t90_3445() -> RT:
  RNode{4800, 4800, RNode{4792, 4798, RTip{}, RTip{}}, RNode{4802, 4805, RTip{}, RTip{}}}

def t90_3446() -> RT:
  RNode{4882, 4885, RNode{4824, 4880, RTip{}, RTip{}}, RNode{4888, 4954, RTip{}, RNode{4957, 4988, RTip{}, RTip{}}}}

def t90_3447() -> RT:
  RNode{11680, 11686, RNode{11648, 11670, RTip{}, RTip{}}, RNode{11688, 11694, RTip{}, RTip{}}}

def t90_3448() -> RT:
  RNode{11712, 11718, RNode{11704, 11710, RTip{}, RTip{}}, RNode{11720, 11726, RTip{}, RNode{11728, 11734, RTip{}, RTip{}}}}

def t90_3449() -> RT:
  RNode{43785, 43790, RNode{43777, 43782, RTip{}, RTip{}}, RNode{43793, 43798, RTip{}, RNode{43808, 43814, RTip{}, RTip{}}}}

def t90_3450() -> RT:
  RNode{124904, 124907, RNode{124896, 124902, RTip{}, RTip{}}, RNode{124909, 124910, RTip{}, RNode{124912, 124926, RTip{}, RTip{}}}}

def t90() -> RT:
  RNode{4992, 5017, RNode{4786, 4789, RNode{4696, 4696, t90_3443(), t90_3444()}, RNode{4808, 4822, t90_3445(), t90_3446()}}, RNode{11736, 11742, RNode{11696, 11702, t90_3447(), t90_3448()}, RNode{43816, 43822, t90_3449(), t90_3450()}}}

def up_90(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t90(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t90(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t90(), True{}, RTip{}, RTip{}}

# \p{Script=Khmer}: 4 ranges
def t91() -> RT:
  RNode{6112, 6121, RNode{6016, 6109, RTip{}, RTip{}}, RNode{6128, 6137, RTip{}, RNode{6624, 6655, RTip{}, RTip{}}}}

def up_91(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t91(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t91(), False{}, RTip{}, RTip{}}
        case True{}:
          UP{t91(), True{}, RTip{}, RTip{}}

# \p{Script=Common}: 174 ranges
def t92_3452() -> RT:
  RNode{171, 185, RTip{}, RTip{}}

def t92_3453() -> RT:
  RNode{741, 745, RTip{}, RTip{}}

def t92_3454() -> RT:
  RNode{903, 903, RTip{}, RTip{}}

def t92_3455() -> RT:
  RNode{1563, 1563, RTip{}, RTip{}}

def t92_3456() -> RT:
  RNode{1757, 1757, RTip{}, RTip{}}

def t92_3451() -> RT:
  RNode{748, 767, RNode{187, 191, RNode{91, 96, RNode{0, 64, RTip{}, RTip{}}, RNode{123, 169, RTip{}, t92_3452()}}, RNode{247, 247, RNode{215, 215, RTip{}, RTip{}}, RNode{697, 735, RTip{}, t92_3453()}}}, RNode{1541, 1541, RNode{894, 894, RNode{884, 884, RTip{}, RTip{}}, RNode{901, 901, RTip{}, t92_3454()}}, RNode{1567, 1567, RNode{1548, 1548, RTip{}, t92_3455()}, RNode{1600, 1600, RTip{}, t92_3456()}}}}

def t92_3458() -> RT:
  RNode{4347, 4347, RTip{}, RTip{}}

def t92_3459() -> RT:
  RNode{6146, 6147, RTip{}, RTip{}}

def t92_3460() -> RT:
  RNode{7393, 7393, RTip{}, RTip{}}

def t92_3461() -> RT:
  RNode{8192, 8203, RTip{}, RTip{}}

def t92_3462() -> RT:
  RNode{8308, 8318, RTip{}, RTip{}}

def t92_3463() -> RT:
  RNode{8448, 8485, RTip{}, RTip{}}

def t92_3457() -> RT:
  RNode{7401, 7404, RNode{5867, 5869, RNode{3647, 3647, RNode{2404, 2405, RTip{}, RTip{}}, RNode{4053, 4056, RTip{}, t92_3458()}}, RNode{6149, 6149, RNode{5941, 5942, RTip{}, t92_3459()}, RNode{7379, 7379, RTip{}, t92_3460()}}}, RNode{8206, 8292, RNode{7413, 7415, RNode{7406, 7411, RTip{}, RTip{}}, RNode{7418, 7418, RTip{}, t92_3461()}}, RNode{8320, 8334, RNode{8294, 8304, RTip{}, t92_3462()}, RNode{8352, 8384, RTip{}, t92_3463()}}}}

def t92_3465() -> RT:
  RNode{8585, 8587, RTip{}, RTip{}}

def t92_3466() -> RT:
  RNode{9312, 10239, RTip{}, RTip{}}

def t92_3467() -> RT:
  RNode{11159, 11263, RTip{}, RTip{}}

def t92_3468() -> RT:
  RNode{12336, 12343, RTip{}, RTip{}}

def t92_3469() -> RT:
  RNode{12448, 12448, RTip{}, RTip{}}

def t92_3470() -> RT:
  RNode{12736, 12773, RTip{}, RTip{}}

def t92_3464() -> RT:
  RNode{11776, 11869, RNode{8592, 9257, RNode{8499, 8525, RNode{8492, 8497, RTip{}, RTip{}}, RNode{8527, 8543, RTip{}, t92_3465()}}, RNode{10496, 11123, RNode{9280, 9290, RTip{}, t92_3466()}, RNode{11126, 11157, RTip{}, t92_3467()}}}, RNode{12348, 12351, RNode{12294, 12294, RNode{12272, 12292, RTip{}, RTip{}}, RNode{12296, 12320, RTip{}, t92_3468()}}, RNode{12539, 12540, RNode{12443, 12444, RTip{}, t92_3469()}, RNode{12688, 12703, RTip{}, t92_3470()}}}}

def t92_3472() -> RT:
  RNode{13144, 13311, RTip{}, RTip{}}

def t92_3473() -> RT:
  RNode{42888, 42890, RTip{}, RTip{}}

def t92_3474() -> RT:
  RNode{43471, 43471, RTip{}, RTip{}}

def t92_3475() -> RT:
  RNode{65072, 65106, RTip{}, RTip{}}

def t92_3476() -> RT:
  RNode{65279, 65279, RTip{}, RTip{}}

def t92_3477() -> RT:
  RNode{65371, 65381, RTip{}, RTip{}}

def t92_3471() -> RT:
  RNode{43867, 43867, RNode{19904, 19967, RNode{12927, 13007, RNode{12832, 12895, RTip{}, RTip{}}, RNode{13055, 13055, RTip{}, t92_3472()}}, RNode{43056, 43065, RNode{42752, 42785, RTip{}, t92_3473()}, RNode{43310, 43310, RTip{}, t92_3474()}}}, RNode{65108, 65126, RNode{64830, 64831, RNode{43882, 43883, RTip{}, RTip{}}, RNode{65040, 65049, RTip{}, t92_3475()}}, RNode{65281, 65312, RNode{65128, 65131, RTip{}, t92_3476()}, RNode{65339, 65344, RTip{}, t92_3477()}}}}

def t92_3479() -> RT:
  RNode{65529, 65533, RTip{}, RTip{}}

def t92_3480() -> RT:
  RNode{65847, 65855, RTip{}, RTip{}}

def t92_3481() -> RT:
  RNode{66273, 66299, RTip{}, RTip{}}

def t92_3482() -> RT:
  RNode{118784, 119029, RTip{}, RTip{}}

def t92_3483() -> RT:
  RNode{119146, 119162, RTip{}, RTip{}}

def t92_3484() -> RT:
  RNode{119214, 119274, RTip{}, RTip{}}

def t92_3478() -> RT:
  RNode{113824, 113827, RNode{65792, 65794, RNode{65504, 65510, RNode{65438, 65439, RTip{}, RTip{}}, RNode{65512, 65518, RTip{}, t92_3479()}}, RNode{65936, 65948, RNode{65799, 65843, RTip{}, t92_3480()}, RNode{66000, 66044, RTip{}, t92_3481()}}}, RNode{119040, 119078, RNode{118016, 118451, RNode{117760, 118009, RTip{}, RTip{}}, RNode{118608, 118723, RTip{}, t92_3482()}}, RNode{119171, 119172, RNode{119081, 119142, RTip{}, t92_3483()}, RNode{119180, 119209, RTip{}, t92_3484()}}}}

def t92_3486() -> RT:
  RNode{119808, 119892, RTip{}, RTip{}}

def t92_3487() -> RT:
  RNode{119970, 119970, RTip{}, RTip{}}

def t92_3488() -> RT:
  RNode{119982, 119993, RTip{}, RTip{}}

def t92_3489() -> RT:
  RNode{120077, 120084, RTip{}, RTip{}}

def t92_3490() -> RT:
  RNode{120123, 120126, RTip{}, RTip{}}

def t92_3491() -> RT:
  RNode{120138, 120144, RTip{}, RTip{}}

def t92_3485() -> RT:
  RNode{119995, 119995, RNode{119894, 119964, RNode{119552, 119638, RNode{119520, 119539, RTip{}, RTip{}}, RNode{119648, 119672, RTip{}, t92_3486()}}, RNode{119973, 119974, RNode{119966, 119967, RTip{}, t92_3487()}, RNode{119977, 119980, RTip{}, t92_3488()}}}, RNode{120086, 120092, RNode{120005, 120069, RNode{119997, 120003, RTip{}, RTip{}}, RNode{120071, 120074, RTip{}, t92_3489()}}, RNode{120128, 120132, RNode{120094, 120121, RTip{}, t92_3490()}, RNode{120134, 120134, RTip{}, t92_3491()}}}}

def t92_3493() -> RT:
  RNode{126209, 126269, RTip{}, RTip{}}

def t92_3494() -> RT:
  RNode{127136, 127150, RTip{}, RTip{}}

def t92_3495() -> RT:
  RNode{127185, 127221, RTip{}, RTip{}}

def t92_3496() -> RT:
  RNode{127552, 127560, RTip{}, RTip{}}

def t92_3497() -> RT:
  RNode{127744, 128727, RTip{}, RTip{}}

def t92_3498() -> RT:
  RNode{128768, 128886, RTip{}, RTip{}}

def t92_3492() -> RT:
  RNode{127232, 127405, RNode{126976, 127019, RNode{120782, 120831, RNode{120488, 120779, RTip{}, RTip{}}, RNode{126065, 126132, RTip{}, t92_3493()}}, RNode{127153, 127167, RNode{127024, 127123, RTip{}, t92_3494()}, RNode{127169, 127183, RTip{}, t92_3495()}}}, RNode{127568, 127569, RNode{127489, 127490, RNode{127462, 127487, RTip{}, RTip{}}, RNode{127504, 127547, RTip{}, t92_3496()}}, RNode{128732, 128748, RNode{127584, 127589, RTip{}, t92_3497()}, RNode{128752, 128764, RTip{}, t92_3498()}}}}

def t92_3500() -> RT:
  RNode{129040, 129095, RTip{}, RTip{}}

def t92_3501() -> RT:
  RNode{129168, 129197, RTip{}, RTip{}}

def t92_3502() -> RT:
  RNode{129280, 129619, RTip{}, RTip{}}

def t92_3503() -> RT:
  RNode{129742, 129756, RTip{}, RTip{}}

def t92_3504() -> RT:
  RNode{129792, 129938, RTip{}, RTip{}}

def t92_3505() -> RT:
  RNode{917536, 917631, RTip{}, RTip{}}

def t92_3499() -> RT:
  RNode{129632, 129645, RNode{129104, 129113, RNode{129008, 129008, RNode{128992, 129003, RTip{}, RTip{}}, RNode{129024, 129035, RTip{}, t92_3500()}}, RNode{129200, 129211, RNode{129120, 129159, RTip{}, t92_3501()}, RNode{129216, 129217, RTip{}, t92_3502()}}}, RNode{129759, 129769, RNode{129664, 129673, RNode{129648, 129660, RTip{}, RTip{}}, RNode{129679, 129734, RTip{}, t92_3503()}}, RNode{129940, 130041, RNode{129776, 129784, RTip{}, t92_3504()}, RNode{917505, 917505, RTip{}, t92_3505()}}}}

def t92() -> RT:
  RNode{65392, 65392, RNode{8487, 8489, RNode{2274, 2274, t92_3451(), t92_3457()}, RNode{12783, 12783, t92_3464(), t92_3471()}}, RNode{120146, 120485, RNode{119488, 119507, t92_3478(), t92_3485()}, RNode{128891, 128985, t92_3492(), t92_3499()}}}

def t92ia() -> RT:
  RNode{924, 924, RTip{}, RNode{956, 956, RTip{}, RTip{}}}

def t92na() -> RT:
  RNode{181, 181, RTip{}, RTip{}}

def up_92(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t92(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t92(), False{}, t92ia(), RTip{}}
        case True{}:
          UP{t92(), True{}, t92na(), RTip{}}

# \p{Script=Inherited}: 29 ranges
def t93_3506() -> RT:
  RNode{768, 879, RTip{}, RNode{1157, 1158, RTip{}, RTip{}}}

def t93_3507() -> RT:
  RNode{2385, 2388, RNode{1648, 1648, RTip{}, RTip{}}, RNode{6832, 6862, RTip{}, RTip{}}}

def t93_3508() -> RT:
  RNode{7394, 7400, RNode{7380, 7392, RTip{}, RTip{}}, RNode{7405, 7405, RTip{}, RTip{}}}

def t93_3509() -> RT:
  RNode{7616, 7679, RNode{7416, 7417, RTip{}, RTip{}}, RNode{8204, 8205, RTip{}, RTip{}}}

def t93_3510() -> RT:
  RNode{12330, 12333, RTip{}, RNode{12441, 12442, RTip{}, RTip{}}}

def t93_3511() -> RT:
  RNode{66045, 66045, RNode{65056, 65069, RTip{}, RTip{}}, RNode{66272, 66272, RTip{}, RTip{}}}

def t93_3512() -> RT:
  RNode{118576, 118598, RNode{118528, 118573, RTip{}, RTip{}}, RNode{119143, 119145, RTip{}, RTip{}}}

def t93_3513() -> RT:
  RNode{119210, 119213, RNode{119173, 119179, RTip{}, RTip{}}, RNode{917760, 917999, RTip{}, RTip{}}}

def t93() -> RT:
  RNode{8400, 8432, RNode{7376, 7378, RNode{1611, 1621, t93_3506(), t93_3507()}, RNode{7412, 7412, t93_3508(), t93_3509()}}, RNode{70459, 70459, RNode{65024, 65039, t93_3510(), t93_3511()}, RNode{119163, 119170, t93_3512(), t93_3513()}}}

def t93ia() -> RT:
  RNode{953, 953, RNode{921, 921, RTip{}, RTip{}}, RNode{8126, 8126, RTip{}, RTip{}}}

def t93na() -> RT:
  RNode{837, 837, RTip{}, RTip{}}

def up_93(icase: Bool, neg: Bool) -> UP:
  match icase:
    case False{}:
      UP{t93(), neg, RTip{}, RTip{}}
    case True{}:
      match neg:
        case False{}:
          UP{t93(), False{}, t93ia(), RTip{}}
        case True{}:
          UP{t93(), True{}, t93na(), RTip{}}

def u_93(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_93(icase, neg)
    case 1n+r:
      UP{RTip{}, False{}, RTip{}, RTip{}}

def u_92(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_92(icase, neg)
    case 1n+r:
      u_93(r, neg, icase)

def u_91(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_91(icase, neg)
    case 1n+r:
      u_92(r, neg, icase)

def u_90(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_90(icase, neg)
    case 1n+r:
      u_91(r, neg, icase)

def u_89(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_89(icase, neg)
    case 1n+r:
      u_90(r, neg, icase)

def u_88(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_88(icase, neg)
    case 1n+r:
      u_89(r, neg, icase)

def u_87(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_87(icase, neg)
    case 1n+r:
      u_88(r, neg, icase)

def u_86(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_86(icase, neg)
    case 1n+r:
      u_87(r, neg, icase)

def u_85(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_85(icase, neg)
    case 1n+r:
      u_86(r, neg, icase)

def u_84(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_84(icase, neg)
    case 1n+r:
      u_85(r, neg, icase)

def u_83(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_83(icase, neg)
    case 1n+r:
      u_84(r, neg, icase)

def u_82(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_82(icase, neg)
    case 1n+r:
      u_83(r, neg, icase)

def u_81(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_81(icase, neg)
    case 1n+r:
      u_82(r, neg, icase)

def u_80(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_80(icase, neg)
    case 1n+r:
      u_81(r, neg, icase)

def u_79(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_79(icase, neg)
    case 1n+r:
      u_80(r, neg, icase)

def u_78(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_78(icase, neg)
    case 1n+r:
      u_79(r, neg, icase)

def u_77(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_77(icase, neg)
    case 1n+r:
      u_78(r, neg, icase)

def u_76(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_76(icase, neg)
    case 1n+r:
      u_77(r, neg, icase)

def u_75(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_75(icase, neg)
    case 1n+r:
      u_76(r, neg, icase)

def u_74(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_74(icase, neg)
    case 1n+r:
      u_75(r, neg, icase)

def u_73(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_73(icase, neg)
    case 1n+r:
      u_74(r, neg, icase)

def u_72(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_72(icase, neg)
    case 1n+r:
      u_73(r, neg, icase)

def u_71(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_71(icase, neg)
    case 1n+r:
      u_72(r, neg, icase)

def u_70(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_70(icase, neg)
    case 1n+r:
      u_71(r, neg, icase)

def u_69(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_69(icase, neg)
    case 1n+r:
      u_70(r, neg, icase)

def u_68(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_68(icase, neg)
    case 1n+r:
      u_69(r, neg, icase)

def u_67(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_67(icase, neg)
    case 1n+r:
      u_68(r, neg, icase)

def u_66(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_66(icase, neg)
    case 1n+r:
      u_67(r, neg, icase)

def u_65(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_65(icase, neg)
    case 1n+r:
      u_66(r, neg, icase)

def u_64(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_64(icase, neg)
    case 1n+r:
      u_65(r, neg, icase)

def u_63(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_63(icase, neg)
    case 1n+r:
      u_64(r, neg, icase)

def u_62(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_62(icase, neg)
    case 1n+r:
      u_63(r, neg, icase)

def u_61(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_61(icase, neg)
    case 1n+r:
      u_62(r, neg, icase)

def u_60(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_60(icase, neg)
    case 1n+r:
      u_61(r, neg, icase)

def u_59(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_59(icase, neg)
    case 1n+r:
      u_60(r, neg, icase)

def u_58(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_58(icase, neg)
    case 1n+r:
      u_59(r, neg, icase)

def u_57(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_57(icase, neg)
    case 1n+r:
      u_58(r, neg, icase)

def u_56(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_56(icase, neg)
    case 1n+r:
      u_57(r, neg, icase)

def u_55(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_55(icase, neg)
    case 1n+r:
      u_56(r, neg, icase)

def u_54(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_54(icase, neg)
    case 1n+r:
      u_55(r, neg, icase)

def u_53(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_53(icase, neg)
    case 1n+r:
      u_54(r, neg, icase)

def u_52(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_52(icase, neg)
    case 1n+r:
      u_53(r, neg, icase)

def u_51(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_51(icase, neg)
    case 1n+r:
      u_52(r, neg, icase)

def u_50(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_50(icase, neg)
    case 1n+r:
      u_51(r, neg, icase)

def u_49(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_49(icase, neg)
    case 1n+r:
      u_50(r, neg, icase)

def u_48(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_48(icase, neg)
    case 1n+r:
      u_49(r, neg, icase)

def u_47(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_47(icase, neg)
    case 1n+r:
      u_48(r, neg, icase)

def u_46(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_46(icase, neg)
    case 1n+r:
      u_47(r, neg, icase)

def u_45(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_45(icase, neg)
    case 1n+r:
      u_46(r, neg, icase)

def u_44(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_44(icase, neg)
    case 1n+r:
      u_45(r, neg, icase)

def u_43(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_43(icase, neg)
    case 1n+r:
      u_44(r, neg, icase)

def u_42(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_42(icase, neg)
    case 1n+r:
      u_43(r, neg, icase)

def u_41(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_41(icase, neg)
    case 1n+r:
      u_42(r, neg, icase)

def u_40(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_40(icase, neg)
    case 1n+r:
      u_41(r, neg, icase)

def u_39(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_39(icase, neg)
    case 1n+r:
      u_40(r, neg, icase)

def u_38(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_38(icase, neg)
    case 1n+r:
      u_39(r, neg, icase)

def u_37(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_37(icase, neg)
    case 1n+r:
      u_38(r, neg, icase)

def u_36(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_36(icase, neg)
    case 1n+r:
      u_37(r, neg, icase)

def u_35(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_35(icase, neg)
    case 1n+r:
      u_36(r, neg, icase)

def u_34(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_34(icase, neg)
    case 1n+r:
      u_35(r, neg, icase)

def u_33(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_33(icase, neg)
    case 1n+r:
      u_34(r, neg, icase)

def u_32(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_32(icase, neg)
    case 1n+r:
      u_33(r, neg, icase)

def u_31(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_31(icase, neg)
    case 1n+r:
      u_32(r, neg, icase)

def u_30(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_30(icase, neg)
    case 1n+r:
      u_31(r, neg, icase)

def u_29(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_29(icase, neg)
    case 1n+r:
      u_30(r, neg, icase)

def u_28(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_28(icase, neg)
    case 1n+r:
      u_29(r, neg, icase)

def u_27(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_27(icase, neg)
    case 1n+r:
      u_28(r, neg, icase)

def u_26(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_26(icase, neg)
    case 1n+r:
      u_27(r, neg, icase)

def u_25(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_25(icase, neg)
    case 1n+r:
      u_26(r, neg, icase)

def u_24(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_24(icase, neg)
    case 1n+r:
      u_25(r, neg, icase)

def u_23(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_23(icase, neg)
    case 1n+r:
      u_24(r, neg, icase)

def u_22(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_22(icase, neg)
    case 1n+r:
      u_23(r, neg, icase)

def u_21(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_21(icase, neg)
    case 1n+r:
      u_22(r, neg, icase)

def u_20(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_20(icase, neg)
    case 1n+r:
      u_21(r, neg, icase)

def u_19(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_19(icase, neg)
    case 1n+r:
      u_20(r, neg, icase)

def u_18(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_18(icase, neg)
    case 1n+r:
      u_19(r, neg, icase)

def u_17(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_17(icase, neg)
    case 1n+r:
      u_18(r, neg, icase)

def u_16(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_16(icase, neg)
    case 1n+r:
      u_17(r, neg, icase)

def u_15(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_15(icase, neg)
    case 1n+r:
      u_16(r, neg, icase)

def u_14(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_14(icase, neg)
    case 1n+r:
      u_15(r, neg, icase)

def u_13(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_13(icase, neg)
    case 1n+r:
      u_14(r, neg, icase)

def u_12(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_12(icase, neg)
    case 1n+r:
      u_13(r, neg, icase)

def u_11(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_11(icase, neg)
    case 1n+r:
      u_12(r, neg, icase)

def u_10(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_10(icase, neg)
    case 1n+r:
      u_11(r, neg, icase)

def u_9(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_9(icase, neg)
    case 1n+r:
      u_10(r, neg, icase)

def u_8(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_8(icase, neg)
    case 1n+r:
      u_9(r, neg, icase)

def u_7(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_7(icase, neg)
    case 1n+r:
      u_8(r, neg, icase)

def u_6(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_6(icase, neg)
    case 1n+r:
      u_7(r, neg, icase)

def u_5(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_5(icase, neg)
    case 1n+r:
      u_6(r, neg, icase)

def u_4(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_4(icase, neg)
    case 1n+r:
      u_5(r, neg, icase)

def u_3(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_3(icase, neg)
    case 1n+r:
      u_4(r, neg, icase)

def u_2(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_2(icase, neg)
    case 1n+r:
      u_3(r, neg, icase)

def u_1(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      up_1(icase, neg)
    case 1n+r:
      u_2(r, neg, icase)

# property id (1-based; 0 matches nothing) -> the member test, \P when neg, under i when icase
def prop_of(n: Nat, +neg: Bool, +icase: Bool) -> UP:
  match n:
    case 0n:
      UP{RTip{}, False{}, RTip{}, RTip{}}
    case 1n+r:
      u_1(r, neg, icase)

def id_31(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Common"), 92, Bool.pick(U32, String.eq(n, "Script=Zyyy"), 92, Bool.pick(U32, String.eq(n, "sc=Zyyy"), 92, Bool.pick(U32, String.eq(n, "Script=Inherited"), 93, Bool.pick(U32, String.eq(n, "sc=Inherited"), 93, Bool.pick(U32, String.eq(n, "Script=Zinh"), 93, Bool.pick(U32, String.eq(n, "sc=Zinh"), 93, Bool.pick(U32, String.eq(n, "Script=Qaai"), 93, Bool.pick(U32, String.eq(n, "sc=Qaai"), 93, 0)))))))))

def id_30(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Han"), 89, Bool.pick(U32, String.eq(n, "Script=Hani"), 89, Bool.pick(U32, String.eq(n, "sc=Hani"), 89, Bool.pick(U32, String.eq(n, "Script=Ethiopic"), 90, Bool.pick(U32, String.eq(n, "sc=Ethiopic"), 90, Bool.pick(U32, String.eq(n, "Script=Ethi"), 90, Bool.pick(U32, String.eq(n, "sc=Ethi"), 90, Bool.pick(U32, String.eq(n, "Script=Khmer"), 91, Bool.pick(U32, String.eq(n, "sc=Khmer"), 91, Bool.pick(U32, String.eq(n, "Script=Khmr"), 91, Bool.pick(U32, String.eq(n, "sc=Khmr"), 91, Bool.pick(U32, String.eq(n, "Script=Common"), 92, id_31(n)))))))))))))

def id_29(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Hangul"), 86, Bool.pick(U32, String.eq(n, "Script=Hang"), 86, Bool.pick(U32, String.eq(n, "sc=Hang"), 86, Bool.pick(U32, String.eq(n, "Script=Hiragana"), 87, Bool.pick(U32, String.eq(n, "sc=Hiragana"), 87, Bool.pick(U32, String.eq(n, "Script=Hira"), 87, Bool.pick(U32, String.eq(n, "sc=Hira"), 87, Bool.pick(U32, String.eq(n, "Script=Katakana"), 88, Bool.pick(U32, String.eq(n, "sc=Katakana"), 88, Bool.pick(U32, String.eq(n, "Script=Kana"), 88, Bool.pick(U32, String.eq(n, "sc=Kana"), 88, Bool.pick(U32, String.eq(n, "Script=Han"), 89, id_30(n)))))))))))))

def id_28(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Beng"), 82, Bool.pick(U32, String.eq(n, "Script=Tamil"), 83, Bool.pick(U32, String.eq(n, "sc=Tamil"), 83, Bool.pick(U32, String.eq(n, "Script=Taml"), 83, Bool.pick(U32, String.eq(n, "sc=Taml"), 83, Bool.pick(U32, String.eq(n, "Script=Thai"), 84, Bool.pick(U32, String.eq(n, "sc=Thai"), 84, Bool.pick(U32, String.eq(n, "Script=Georgian"), 85, Bool.pick(U32, String.eq(n, "sc=Georgian"), 85, Bool.pick(U32, String.eq(n, "Script=Geor"), 85, Bool.pick(U32, String.eq(n, "sc=Geor"), 85, Bool.pick(U32, String.eq(n, "Script=Hangul"), 86, id_29(n)))))))))))))

def id_27(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Hebr"), 79, Bool.pick(U32, String.eq(n, "Script=Arabic"), 80, Bool.pick(U32, String.eq(n, "sc=Arabic"), 80, Bool.pick(U32, String.eq(n, "Script=Arab"), 80, Bool.pick(U32, String.eq(n, "sc=Arab"), 80, Bool.pick(U32, String.eq(n, "Script=Devanagari"), 81, Bool.pick(U32, String.eq(n, "sc=Devanagari"), 81, Bool.pick(U32, String.eq(n, "Script=Deva"), 81, Bool.pick(U32, String.eq(n, "sc=Deva"), 81, Bool.pick(U32, String.eq(n, "Script=Bengali"), 82, Bool.pick(U32, String.eq(n, "sc=Bengali"), 82, Bool.pick(U32, String.eq(n, "Script=Beng"), 82, id_28(n)))))))))))))

def id_26(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "sc=Grek"), 76, Bool.pick(U32, String.eq(n, "Script=Cyrillic"), 77, Bool.pick(U32, String.eq(n, "sc=Cyrillic"), 77, Bool.pick(U32, String.eq(n, "Script=Cyrl"), 77, Bool.pick(U32, String.eq(n, "sc=Cyrl"), 77, Bool.pick(U32, String.eq(n, "Script=Armenian"), 78, Bool.pick(U32, String.eq(n, "sc=Armenian"), 78, Bool.pick(U32, String.eq(n, "Script=Armn"), 78, Bool.pick(U32, String.eq(n, "sc=Armn"), 78, Bool.pick(U32, String.eq(n, "Script=Hebrew"), 79, Bool.pick(U32, String.eq(n, "sc=Hebrew"), 79, Bool.pick(U32, String.eq(n, "Script=Hebr"), 79, id_27(n)))))))))))))

def id_25(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Term"), 72, Bool.pick(U32, String.eq(n, "Sentence_Terminal"), 73, Bool.pick(U32, String.eq(n, "STerm"), 73, Bool.pick(U32, String.eq(n, "Extender"), 74, Bool.pick(U32, String.eq(n, "Ext"), 74, Bool.pick(U32, String.eq(n, "Script=Latin"), 75, Bool.pick(U32, String.eq(n, "sc=Latin"), 75, Bool.pick(U32, String.eq(n, "Script=Latn"), 75, Bool.pick(U32, String.eq(n, "sc=Latn"), 75, Bool.pick(U32, String.eq(n, "Script=Greek"), 76, Bool.pick(U32, String.eq(n, "sc=Greek"), 76, Bool.pick(U32, String.eq(n, "Script=Grek"), 76, id_26(n)))))))))))))

def id_24(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "VS"), 66, Bool.pick(U32, String.eq(n, "Join_Control"), 67, Bool.pick(U32, String.eq(n, "Join_C"), 67, Bool.pick(U32, String.eq(n, "Noncharacter_Code_Point"), 68, Bool.pick(U32, String.eq(n, "NChar"), 68, Bool.pick(U32, String.eq(n, "Pattern_White_Space"), 69, Bool.pick(U32, String.eq(n, "Pat_WS"), 69, Bool.pick(U32, String.eq(n, "Pattern_Syntax"), 70, Bool.pick(U32, String.eq(n, "Pat_Syn"), 70, Bool.pick(U32, String.eq(n, "Quotation_Mark"), 71, Bool.pick(U32, String.eq(n, "QMark"), 71, Bool.pick(U32, String.eq(n, "Terminal_Punctuation"), 72, id_25(n)))))))))))))

def id_23(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Hex_Digit"), 59, Bool.pick(U32, String.eq(n, "Hex"), 59, Bool.pick(U32, String.eq(n, "Math"), 60, Bool.pick(U32, String.eq(n, "Dash"), 61, Bool.pick(U32, String.eq(n, "Ideographic"), 62, Bool.pick(U32, String.eq(n, "Ideo"), 62, Bool.pick(U32, String.eq(n, "Cased"), 63, Bool.pick(U32, String.eq(n, "Case_Ignorable"), 64, Bool.pick(U32, String.eq(n, "CI"), 64, Bool.pick(U32, String.eq(n, "Default_Ignorable_Code_Point"), 65, Bool.pick(U32, String.eq(n, "DI"), 65, Bool.pick(U32, String.eq(n, "Variation_Selector"), 66, id_24(n)))))))))))))

def id_22(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "ID_Start"), 53, Bool.pick(U32, String.eq(n, "IDS"), 53, Bool.pick(U32, String.eq(n, "ID_Continue"), 54, Bool.pick(U32, String.eq(n, "IDC"), 54, Bool.pick(U32, String.eq(n, "XID_Start"), 55, Bool.pick(U32, String.eq(n, "XIDS"), 55, Bool.pick(U32, String.eq(n, "XID_Continue"), 56, Bool.pick(U32, String.eq(n, "XIDC"), 56, Bool.pick(U32, String.eq(n, "Diacritic"), 57, Bool.pick(U32, String.eq(n, "Dia"), 57, Bool.pick(U32, String.eq(n, "ASCII_Hex_Digit"), 58, Bool.pick(U32, String.eq(n, "AHex"), 58, id_23(n)))))))))))))

def id_21(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Emoji_Presentation"), 47, Bool.pick(U32, String.eq(n, "EPres"), 47, Bool.pick(U32, String.eq(n, "Extended_Pictographic"), 48, Bool.pick(U32, String.eq(n, "ExtPict"), 48, Bool.pick(U32, String.eq(n, "Emoji_Modifier"), 49, Bool.pick(U32, String.eq(n, "EMod"), 49, Bool.pick(U32, String.eq(n, "Emoji_Modifier_Base"), 50, Bool.pick(U32, String.eq(n, "EBase"), 50, Bool.pick(U32, String.eq(n, "Emoji_Component"), 51, Bool.pick(U32, String.eq(n, "EComp"), 51, Bool.pick(U32, String.eq(n, "Regional_Indicator"), 52, Bool.pick(U32, String.eq(n, "RI"), 52, id_22(n)))))))))))))

def id_20(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Any"), 39, Bool.pick(U32, String.eq(n, "ASCII"), 40, Bool.pick(U32, String.eq(n, "Assigned"), 41, Bool.pick(U32, String.eq(n, "Alphabetic"), 42, Bool.pick(U32, String.eq(n, "Alpha"), 42, Bool.pick(U32, String.eq(n, "White_Space"), 43, Bool.pick(U32, String.eq(n, "space"), 43, Bool.pick(U32, String.eq(n, "Uppercase"), 44, Bool.pick(U32, String.eq(n, "Upper"), 44, Bool.pick(U32, String.eq(n, "Lowercase"), 45, Bool.pick(U32, String.eq(n, "Lower"), 45, Bool.pick(U32, String.eq(n, "Emoji"), 46, id_21(n)))))))))))))

def id_19(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Cn"), 37, Bool.pick(U32, String.eq(n, "gc=Cn"), 37, Bool.pick(U32, String.eq(n, "General_Category=Cn"), 37, Bool.pick(U32, String.eq(n, "Unassigned"), 37, Bool.pick(U32, String.eq(n, "gc=Unassigned"), 37, Bool.pick(U32, String.eq(n, "General_Category=Unassigned"), 37, Bool.pick(U32, String.eq(n, "Cs"), 38, Bool.pick(U32, String.eq(n, "gc=Cs"), 38, Bool.pick(U32, String.eq(n, "General_Category=Cs"), 38, Bool.pick(U32, String.eq(n, "Surrogate"), 38, Bool.pick(U32, String.eq(n, "gc=Surrogate"), 38, Bool.pick(U32, String.eq(n, "General_Category=Surrogate"), 38, id_20(n)))))))))))))

def id_18(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Cf"), 35, Bool.pick(U32, String.eq(n, "gc=Cf"), 35, Bool.pick(U32, String.eq(n, "General_Category=Cf"), 35, Bool.pick(U32, String.eq(n, "Format"), 35, Bool.pick(U32, String.eq(n, "gc=Format"), 35, Bool.pick(U32, String.eq(n, "General_Category=Format"), 35, Bool.pick(U32, String.eq(n, "Co"), 36, Bool.pick(U32, String.eq(n, "gc=Co"), 36, Bool.pick(U32, String.eq(n, "General_Category=Co"), 36, Bool.pick(U32, String.eq(n, "Private_Use"), 36, Bool.pick(U32, String.eq(n, "gc=Private_Use"), 36, Bool.pick(U32, String.eq(n, "General_Category=Private_Use"), 36, id_19(n)))))))))))))

def id_17(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Other"), 33, Bool.pick(U32, String.eq(n, "gc=Other"), 33, Bool.pick(U32, String.eq(n, "General_Category=Other"), 33, Bool.pick(U32, String.eq(n, "Cc"), 34, Bool.pick(U32, String.eq(n, "gc=Cc"), 34, Bool.pick(U32, String.eq(n, "General_Category=Cc"), 34, Bool.pick(U32, String.eq(n, "Control"), 34, Bool.pick(U32, String.eq(n, "gc=Control"), 34, Bool.pick(U32, String.eq(n, "General_Category=Control"), 34, Bool.pick(U32, String.eq(n, "cntrl"), 34, Bool.pick(U32, String.eq(n, "gc=cntrl"), 34, Bool.pick(U32, String.eq(n, "General_Category=cntrl"), 34, id_18(n)))))))))))))

def id_16(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Line_Separator"), 31, Bool.pick(U32, String.eq(n, "gc=Line_Separator"), 31, Bool.pick(U32, String.eq(n, "General_Category=Line_Separator"), 31, Bool.pick(U32, String.eq(n, "Zp"), 32, Bool.pick(U32, String.eq(n, "gc=Zp"), 32, Bool.pick(U32, String.eq(n, "General_Category=Zp"), 32, Bool.pick(U32, String.eq(n, "Paragraph_Separator"), 32, Bool.pick(U32, String.eq(n, "gc=Paragraph_Separator"), 32, Bool.pick(U32, String.eq(n, "General_Category=Paragraph_Separator"), 32, Bool.pick(U32, String.eq(n, "C"), 33, Bool.pick(U32, String.eq(n, "gc=C"), 33, Bool.pick(U32, String.eq(n, "General_Category=C"), 33, id_17(n)))))))))))))

def id_15(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Separator"), 29, Bool.pick(U32, String.eq(n, "gc=Separator"), 29, Bool.pick(U32, String.eq(n, "General_Category=Separator"), 29, Bool.pick(U32, String.eq(n, "Zs"), 30, Bool.pick(U32, String.eq(n, "gc=Zs"), 30, Bool.pick(U32, String.eq(n, "General_Category=Zs"), 30, Bool.pick(U32, String.eq(n, "Space_Separator"), 30, Bool.pick(U32, String.eq(n, "gc=Space_Separator"), 30, Bool.pick(U32, String.eq(n, "General_Category=Space_Separator"), 30, Bool.pick(U32, String.eq(n, "Zl"), 31, Bool.pick(U32, String.eq(n, "gc=Zl"), 31, Bool.pick(U32, String.eq(n, "General_Category=Zl"), 31, id_16(n)))))))))))))

def id_14(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Modifier_Symbol"), 27, Bool.pick(U32, String.eq(n, "gc=Modifier_Symbol"), 27, Bool.pick(U32, String.eq(n, "General_Category=Modifier_Symbol"), 27, Bool.pick(U32, String.eq(n, "So"), 28, Bool.pick(U32, String.eq(n, "gc=So"), 28, Bool.pick(U32, String.eq(n, "General_Category=So"), 28, Bool.pick(U32, String.eq(n, "Other_Symbol"), 28, Bool.pick(U32, String.eq(n, "gc=Other_Symbol"), 28, Bool.pick(U32, String.eq(n, "General_Category=Other_Symbol"), 28, Bool.pick(U32, String.eq(n, "Z"), 29, Bool.pick(U32, String.eq(n, "gc=Z"), 29, Bool.pick(U32, String.eq(n, "General_Category=Z"), 29, id_15(n)))))))))))))

def id_13(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Math_Symbol"), 25, Bool.pick(U32, String.eq(n, "gc=Math_Symbol"), 25, Bool.pick(U32, String.eq(n, "General_Category=Math_Symbol"), 25, Bool.pick(U32, String.eq(n, "Sc"), 26, Bool.pick(U32, String.eq(n, "gc=Sc"), 26, Bool.pick(U32, String.eq(n, "General_Category=Sc"), 26, Bool.pick(U32, String.eq(n, "Currency_Symbol"), 26, Bool.pick(U32, String.eq(n, "gc=Currency_Symbol"), 26, Bool.pick(U32, String.eq(n, "General_Category=Currency_Symbol"), 26, Bool.pick(U32, String.eq(n, "Sk"), 27, Bool.pick(U32, String.eq(n, "gc=Sk"), 27, Bool.pick(U32, String.eq(n, "General_Category=Sk"), 27, id_14(n)))))))))))))

def id_12(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Other_Punctuation"), 23, Bool.pick(U32, String.eq(n, "gc=Other_Punctuation"), 23, Bool.pick(U32, String.eq(n, "General_Category=Other_Punctuation"), 23, Bool.pick(U32, String.eq(n, "S"), 24, Bool.pick(U32, String.eq(n, "gc=S"), 24, Bool.pick(U32, String.eq(n, "General_Category=S"), 24, Bool.pick(U32, String.eq(n, "Symbol"), 24, Bool.pick(U32, String.eq(n, "gc=Symbol"), 24, Bool.pick(U32, String.eq(n, "General_Category=Symbol"), 24, Bool.pick(U32, String.eq(n, "Sm"), 25, Bool.pick(U32, String.eq(n, "gc=Sm"), 25, Bool.pick(U32, String.eq(n, "General_Category=Sm"), 25, id_13(n)))))))))))))

def id_11(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Initial_Punctuation"), 21, Bool.pick(U32, String.eq(n, "gc=Initial_Punctuation"), 21, Bool.pick(U32, String.eq(n, "General_Category=Initial_Punctuation"), 21, Bool.pick(U32, String.eq(n, "Pf"), 22, Bool.pick(U32, String.eq(n, "gc=Pf"), 22, Bool.pick(U32, String.eq(n, "General_Category=Pf"), 22, Bool.pick(U32, String.eq(n, "Final_Punctuation"), 22, Bool.pick(U32, String.eq(n, "gc=Final_Punctuation"), 22, Bool.pick(U32, String.eq(n, "General_Category=Final_Punctuation"), 22, Bool.pick(U32, String.eq(n, "Po"), 23, Bool.pick(U32, String.eq(n, "gc=Po"), 23, Bool.pick(U32, String.eq(n, "General_Category=Po"), 23, id_12(n)))))))))))))

def id_10(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Open_Punctuation"), 19, Bool.pick(U32, String.eq(n, "gc=Open_Punctuation"), 19, Bool.pick(U32, String.eq(n, "General_Category=Open_Punctuation"), 19, Bool.pick(U32, String.eq(n, "Pe"), 20, Bool.pick(U32, String.eq(n, "gc=Pe"), 20, Bool.pick(U32, String.eq(n, "General_Category=Pe"), 20, Bool.pick(U32, String.eq(n, "Close_Punctuation"), 20, Bool.pick(U32, String.eq(n, "gc=Close_Punctuation"), 20, Bool.pick(U32, String.eq(n, "General_Category=Close_Punctuation"), 20, Bool.pick(U32, String.eq(n, "Pi"), 21, Bool.pick(U32, String.eq(n, "gc=Pi"), 21, Bool.pick(U32, String.eq(n, "General_Category=Pi"), 21, id_11(n)))))))))))))

def id_9(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Connector_Punctuation"), 17, Bool.pick(U32, String.eq(n, "gc=Connector_Punctuation"), 17, Bool.pick(U32, String.eq(n, "General_Category=Connector_Punctuation"), 17, Bool.pick(U32, String.eq(n, "Pd"), 18, Bool.pick(U32, String.eq(n, "gc=Pd"), 18, Bool.pick(U32, String.eq(n, "General_Category=Pd"), 18, Bool.pick(U32, String.eq(n, "Dash_Punctuation"), 18, Bool.pick(U32, String.eq(n, "gc=Dash_Punctuation"), 18, Bool.pick(U32, String.eq(n, "General_Category=Dash_Punctuation"), 18, Bool.pick(U32, String.eq(n, "Ps"), 19, Bool.pick(U32, String.eq(n, "gc=Ps"), 19, Bool.pick(U32, String.eq(n, "General_Category=Ps"), 19, id_10(n)))))))))))))

def id_8(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "P"), 16, Bool.pick(U32, String.eq(n, "gc=P"), 16, Bool.pick(U32, String.eq(n, "General_Category=P"), 16, Bool.pick(U32, String.eq(n, "Punctuation"), 16, Bool.pick(U32, String.eq(n, "gc=Punctuation"), 16, Bool.pick(U32, String.eq(n, "General_Category=Punctuation"), 16, Bool.pick(U32, String.eq(n, "punct"), 16, Bool.pick(U32, String.eq(n, "gc=punct"), 16, Bool.pick(U32, String.eq(n, "General_Category=punct"), 16, Bool.pick(U32, String.eq(n, "Pc"), 17, Bool.pick(U32, String.eq(n, "gc=Pc"), 17, Bool.pick(U32, String.eq(n, "General_Category=Pc"), 17, id_9(n)))))))))))))

def id_7(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Nl"), 14, Bool.pick(U32, String.eq(n, "gc=Nl"), 14, Bool.pick(U32, String.eq(n, "General_Category=Nl"), 14, Bool.pick(U32, String.eq(n, "Letter_Number"), 14, Bool.pick(U32, String.eq(n, "gc=Letter_Number"), 14, Bool.pick(U32, String.eq(n, "General_Category=Letter_Number"), 14, Bool.pick(U32, String.eq(n, "No"), 15, Bool.pick(U32, String.eq(n, "gc=No"), 15, Bool.pick(U32, String.eq(n, "General_Category=No"), 15, Bool.pick(U32, String.eq(n, "Other_Number"), 15, Bool.pick(U32, String.eq(n, "gc=Other_Number"), 15, Bool.pick(U32, String.eq(n, "General_Category=Other_Number"), 15, id_8(n)))))))))))))

def id_6(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Number"), 12, Bool.pick(U32, String.eq(n, "gc=Number"), 12, Bool.pick(U32, String.eq(n, "General_Category=Number"), 12, Bool.pick(U32, String.eq(n, "Nd"), 13, Bool.pick(U32, String.eq(n, "gc=Nd"), 13, Bool.pick(U32, String.eq(n, "General_Category=Nd"), 13, Bool.pick(U32, String.eq(n, "Decimal_Number"), 13, Bool.pick(U32, String.eq(n, "gc=Decimal_Number"), 13, Bool.pick(U32, String.eq(n, "General_Category=Decimal_Number"), 13, Bool.pick(U32, String.eq(n, "digit"), 13, Bool.pick(U32, String.eq(n, "gc=digit"), 13, Bool.pick(U32, String.eq(n, "General_Category=digit"), 13, id_7(n)))))))))))))

def id_5(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Spacing_Mark"), 10, Bool.pick(U32, String.eq(n, "gc=Spacing_Mark"), 10, Bool.pick(U32, String.eq(n, "General_Category=Spacing_Mark"), 10, Bool.pick(U32, String.eq(n, "Me"), 11, Bool.pick(U32, String.eq(n, "gc=Me"), 11, Bool.pick(U32, String.eq(n, "General_Category=Me"), 11, Bool.pick(U32, String.eq(n, "Enclosing_Mark"), 11, Bool.pick(U32, String.eq(n, "gc=Enclosing_Mark"), 11, Bool.pick(U32, String.eq(n, "General_Category=Enclosing_Mark"), 11, Bool.pick(U32, String.eq(n, "N"), 12, Bool.pick(U32, String.eq(n, "gc=N"), 12, Bool.pick(U32, String.eq(n, "General_Category=N"), 12, id_6(n)))))))))))))

def id_4(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Combining_Mark"), 8, Bool.pick(U32, String.eq(n, "gc=Combining_Mark"), 8, Bool.pick(U32, String.eq(n, "General_Category=Combining_Mark"), 8, Bool.pick(U32, String.eq(n, "Mn"), 9, Bool.pick(U32, String.eq(n, "gc=Mn"), 9, Bool.pick(U32, String.eq(n, "General_Category=Mn"), 9, Bool.pick(U32, String.eq(n, "Nonspacing_Mark"), 9, Bool.pick(U32, String.eq(n, "gc=Nonspacing_Mark"), 9, Bool.pick(U32, String.eq(n, "General_Category=Nonspacing_Mark"), 9, Bool.pick(U32, String.eq(n, "Mc"), 10, Bool.pick(U32, String.eq(n, "gc=Mc"), 10, Bool.pick(U32, String.eq(n, "General_Category=Mc"), 10, id_5(n)))))))))))))

def id_3(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Lo"), 7, Bool.pick(U32, String.eq(n, "gc=Lo"), 7, Bool.pick(U32, String.eq(n, "General_Category=Lo"), 7, Bool.pick(U32, String.eq(n, "Other_Letter"), 7, Bool.pick(U32, String.eq(n, "gc=Other_Letter"), 7, Bool.pick(U32, String.eq(n, "General_Category=Other_Letter"), 7, Bool.pick(U32, String.eq(n, "M"), 8, Bool.pick(U32, String.eq(n, "gc=M"), 8, Bool.pick(U32, String.eq(n, "General_Category=M"), 8, Bool.pick(U32, String.eq(n, "Mark"), 8, Bool.pick(U32, String.eq(n, "gc=Mark"), 8, Bool.pick(U32, String.eq(n, "General_Category=Mark"), 8, id_4(n)))))))))))))

def id_2(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "LC"), 5, Bool.pick(U32, String.eq(n, "gc=LC"), 5, Bool.pick(U32, String.eq(n, "General_Category=LC"), 5, Bool.pick(U32, String.eq(n, "Cased_Letter"), 5, Bool.pick(U32, String.eq(n, "gc=Cased_Letter"), 5, Bool.pick(U32, String.eq(n, "General_Category=Cased_Letter"), 5, Bool.pick(U32, String.eq(n, "Lm"), 6, Bool.pick(U32, String.eq(n, "gc=Lm"), 6, Bool.pick(U32, String.eq(n, "General_Category=Lm"), 6, Bool.pick(U32, String.eq(n, "Modifier_Letter"), 6, Bool.pick(U32, String.eq(n, "gc=Modifier_Letter"), 6, Bool.pick(U32, String.eq(n, "General_Category=Modifier_Letter"), 6, id_3(n)))))))))))))

def id_1(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "Ll"), 3, Bool.pick(U32, String.eq(n, "gc=Ll"), 3, Bool.pick(U32, String.eq(n, "General_Category=Ll"), 3, Bool.pick(U32, String.eq(n, "Lowercase_Letter"), 3, Bool.pick(U32, String.eq(n, "gc=Lowercase_Letter"), 3, Bool.pick(U32, String.eq(n, "General_Category=Lowercase_Letter"), 3, Bool.pick(U32, String.eq(n, "Lt"), 4, Bool.pick(U32, String.eq(n, "gc=Lt"), 4, Bool.pick(U32, String.eq(n, "General_Category=Lt"), 4, Bool.pick(U32, String.eq(n, "Titlecase_Letter"), 4, Bool.pick(U32, String.eq(n, "gc=Titlecase_Letter"), 4, Bool.pick(U32, String.eq(n, "General_Category=Titlecase_Letter"), 4, id_2(n)))))))))))))

def id_0(+n: String) -> U32:
  Bool.pick(U32, String.eq(n, "L"), 1, Bool.pick(U32, String.eq(n, "gc=L"), 1, Bool.pick(U32, String.eq(n, "General_Category=L"), 1, Bool.pick(U32, String.eq(n, "Letter"), 1, Bool.pick(U32, String.eq(n, "gc=Letter"), 1, Bool.pick(U32, String.eq(n, "General_Category=Letter"), 1, Bool.pick(U32, String.eq(n, "Lu"), 2, Bool.pick(U32, String.eq(n, "gc=Lu"), 2, Bool.pick(U32, String.eq(n, "General_Category=Lu"), 2, Bool.pick(U32, String.eq(n, "Uppercase_Letter"), 2, Bool.pick(U32, String.eq(n, "gc=Uppercase_Letter"), 2, Bool.pick(U32, String.eq(n, "General_Category=Uppercase_Letter"), 2, id_1(n)))))))))))))

# the id of a property spelling (General_Category, binary, Script=), 0 if not listed
def id_of(+n: String) -> U32:
  id_0(n)

# how many properties there are
def count() -> U32:
  93
