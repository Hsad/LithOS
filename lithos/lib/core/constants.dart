const double kBlockBase = 40.0;
// Each deferral adds 25% of a standard block's "volume".
const double kDeferralScale = kBlockBase * 0.25; // 10.0

const Map<String, double> kBurnerWeights = {
  'frontBurner': 4.0,
  'normal': 2.0,
  'backBurner': 1.0,
  'shelved': 0.0,
};

const double kProjectSequenceBoost = 3.0;

const int kDefaultShelfDays = 30;
const int kMinShelfDays = 1;
const int kMaxShelfDays = 180;

// Physics world scale: pixels per metre
const double kPhysicsScale = 30.0;
