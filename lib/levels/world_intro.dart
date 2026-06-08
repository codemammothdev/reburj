import 'dart:ui';

import '../engine/level.dart';
import '../engine/movement.dart';

class RampUpIntro extends Level {
  RampUpIntro()
      : super(600.0, 600.0, const Offset(105.0, 455.0),
            const Offset(530.0, 330.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(480.0, 320.0, 300.0, 160.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(90.0, 70.0, 105.0, 355.0);
    addBrick(80.0, 40.0, 190.0, 340.0);
    addBrick(150.0, 20.0, 305.0, 330.0);
  }

  @override
  String get name => 'THE FIRST LEVEL';
}

class RampUpGapOne extends Level {
  RampUpGapOne()
      : super(600.0, 600.0, const Offset(105.0, 420.0),
            const Offset(530.0, 290.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(170.0, 340.0, 145.0, 170.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(230.0, 280.0, 425.0, 140.0);
  }

  @override
  String get name => 'DON\'T FALL';
}

class RampUpGapTwo extends Level {
  RampUpGapTwo()
      : super(600.0, 600.0, const Offset(110.0, 405.0),
            const Offset(530.0, 330.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(190.0, 320.0, 155.0, 160.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(190.0, 320.0, 445.0, 160.0);
    addBrick(20.0, 30.0, 70.0, 335.0);
  }

  @override
  String get name => 'DON\'T FALL AGAIN';
}

class RampUpDropTurn extends Level {
  RampUpDropTurn()
      : super(600.0, 640.0, const Offset(115.0, 580.0),
            const Offset(70.0, 240.0)) {
    addBrick(60.0, 640.0, 30.0, 320.0);
    addBrick(60.0, 640.0, 570.0, 320.0);
    addBrick(480.0, 230.0, 300.0, 115.0);
    addBrick(120.0, 100.0, 120.0, 480.0);
    addBrick(130.0, 80.0, 245.0, 470.0);
    addBrick(130.0, 40.0, 375.0, 450.0);
    addBrick(120.0, 120.0, 480.0, 290.0);
    addBrick(150.0, 70.0, 345.0, 265.0);
    addBrick(90.0, 40.0, 225.0, 250.0);
    addBrick(30.0, 20.0, 405.0, 310.0);
    addBrick(20.0, 40.0, 70.0, 550.0);
    addBrick(20.0, 20.0, 320.0, 480.0);
    addBrick(170.0, 40.0, 145.0, 410.0);
    addBrick(40.0, 20.0, 250.0, 420.0);
    addBrick(30.0, 40.0, 75.0, 370.0);
  }

  @override
  String get name => 'HOW DO I TURN BACK?';
}

class RampUpFlatTurn extends Level {
  RampUpFlatTurn()
      : super(640.0, 600.0, const Offset(220.0, 400.0),
            const Offset(115.0, 305.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(430.0, 310.0, 365.0, 155.0);
    addBrick(60.0, 600.0, 610.0, 300.0);
    addBrick(260.0, 20.0, 295.0, 320.0);
    addBrick(140.0, 20.0, 255.0, 340.0);
    addBrick(90.0, 290.0, 105.0, 145.0);
    addBrick(20.0, 20.0, 70.0, 300.0);
  }

  @override
  String get name => 'BUT IT\'S THAT WAY';
}

class RampUpFlatTurnGap extends Level {
  RampUpFlatTurnGap()
      : super(720.0, 600.0, const Offset(255.0, 435.0),
            const Offset(95.0, 340.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 690.0, 300.0);
    addBrick(110.0, 330.0, 115.0, 165.0);
    addBrick(310.0, 350.0, 325.0, 175.0);
    addBrick(100.0, 370.0, 610.0, 185.0);
    addBrick(170.0, 20.0, 280.0, 360.0);
    addBrick(20.0, 100.0, 70.0, 380.0);
    addBrick(130.0, 20.0, 275.0, 380.0);
  }

  @override
  String get name => 'WATCH YOUR STEP';
}

class RampUpPlatform extends Level {
  RampUpPlatform()
      : super(600.0, 600.0, const Offset(130.0, 360.0),
            const Offset(495.0, 340.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(130.0, 280.0, 125.0, 140.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(130.0, 330.0, 475.0, 165.0);
    addBrick(30.0, 30.0, 75.0, 295.0);
    addBrick(30.0, 50.0, 525.0, 355.0);
    addBrick(20.0, 70.0, 200.0, 35.0);
    addMovingBrick(120.0, 50.0, 300.0, 225.0,
        MovementDescriptor(0.0, 110.0, legDuration: 3.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'IT MOVES';
}

class RampUpTurnPlatform extends Level {
  RampUpTurnPlatform()
      : super(600.0, 600.0, const Offset(135.0, 390.0),
            const Offset(80.0, 295.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(110.0, 280.0, 115.0, 140.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(50.0, 70.0, 145.0, 315.0);
    addBrick(20.0, 30.0, 110.0, 295.0);
    addBrick(180.0, 300.0, 450.0, 150.0);
    addBrick(100.0, 40.0, 410.0, 320.0);
    addBrick(20.0, 20.0, 470.0, 310.0);
    addMovingBrick(120.0, 40.0, 265.0, 405.0,
        MovementDescriptor(0.0, -130.0,
            legDuration: 3.6, ease: Ease.sineInOut));
  }

  @override
  String get name => 'MOVING BACK';
}

class RampUpFallTurnGap extends Level {
  RampUpFallTurnGap()
      : super(600.0, 700.0, const Offset(115.0, 510.0),
            const Offset(90.0, 210.0)) {
    addBrick(60.0, 700.0, 30.0, 350.0);
    addBrick(40.0, 700.0, 580.0, 350.0);
    addBrick(110.0, 120.0, 115.0, 400.0);
    addBrick(70.0, 20.0, 120.0, 470.0);
    addBrick(180.0, 200.0, 150.0, 100.0);
    addBrick(80.0, 20.0, 100.0, 330.0);
    addBrick(60.0, 80.0, 200.0, 395.0);
    addBrick(130.0, 20.0, 340.0, 475.0);
    addBrick(50.0, 20.0, 360.0, 455.0);
    addBrick(70.0, 260.0, 370.0, 130.0);
    addBrick(60.0, 400.0, 510.0, 200.0);
    addBrick(20.0, 560.0, 550.0, 280.0);
    addBrick(20.0, 60.0, 70.0, 230.0);
    addBrick(20.0, 90.0, 325.0, 45.0);
    addBrick(50.0, 10.0, 225.0, 350.0);
    addBrick(30.0, 50.0, 245.0, 380.0);
    addBrick(20.0, 10.0, 375.0, 440.0);
  }

  @override
  String get name => 'OVER UNDER YES';
}

class RampUpFallTurnPlatform extends Level {
  RampUpFallTurnPlatform()
      : super(600.0, 600.0, const Offset(90.0, 465.0),
            const Offset(70.0, 270.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(110.0, 240.0, 115.0, 120.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(90.0, 50.0, 105.0, 410.0);
    addBrick(20.0, 30.0, 160.0, 410.0);
    addBrick(60.0, 20.0, 90.0, 250.0);
    addBrick(130.0, 340.0, 475.0, 170.0);
    addBrick(20.0, 90.0, 400.0, 45.0);
    addBrick(20.0, 190.0, 530.0, 435.0);
    addMovingBrick(90.0, 50.0, 290.0, 235.0,
        MovementDescriptor(0.0, 190.0, legDuration: 4.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'UNSAFE ELEVATOR';
}

class RampUpCrossingOne extends Level {
  RampUpCrossingOne()
      : super(780.0, 600.0, const Offset(130.0, 450.0),
            const Offset(710.0, 410.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 750.0, 300.0);
    addBrick(110.0, 380.0, 115.0, 190.0);
    addBrick(50.0, 330.0, 275.0, 160.0);
    addBrick(70.0, 370.0, 485.0, 185.0);
    addBrick(60.0, 400.0, 690.0, 200.0);
    addBrick(20.0, 60.0, 70.0, 410.0);
    addBrick(30.0, 30.0, 95.0, 395.0);
    addMovingBrick(50.0, 50.0, 375.0, 260.0,
        MovementDescriptor(0.0, 90.0, legDuration: 4.5, ease: Ease.sineInOut));
    addMovingBrick(50.0, 50.0, 590.0, 430.0,
        MovementDescriptor(0.0, -90.0,
            legDuration: 4.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'CROSSING';
}

class RampUpCrossingTwo extends Level {
  RampUpCrossingTwo()
      : super(780.0, 600.0, const Offset(90.0, 475.0),
            const Offset(710.0, 420.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 750.0, 300.0);
    addBrick(60.0, 430.0, 90.0, 215.0);
    addBrick(80.0, 380.0, 205.0, 190.0);
    addBrick(50.0, 320.0, 340.0, 160.0);
    addMovingBrick(70.0, 50.0, 505.0, 325.0,
        MovementDescriptor(-80.0, 0.0,
            legDuration: 4.5, ease: Ease.sineInOut));
    addMovingBrick(70.0, 50.0, 595.0, 325.0,
        MovementDescriptor(0.0, 80.0, legDuration: 4.5, ease: Ease.sineInOut));
    addBrick(60.0, 40.0, 690.0, 390.0);
    addBrick(40.0, 30.0, 700.0, 355.0);
    addBrick(20.0, 180.0, 255.0, 90.0);
    addBrick(20.0, 40.0, 375.0, 20.0);
  }

  @override
  String get name => 'HANDOFF';
}

class RampUpCrossingThree extends Level {
  RampUpCrossingThree()
      : super(880.0, 600.0, const Offset(105.0, 475.0),
            const Offset(810.0, 450.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 850.0, 300.0);
    addBrick(70.0, 410.0, 95.0, 205.0);
    addBrick(20.0, 120.0, 70.0, 470.0);
    addBrick(50.0, 380.0, 205.0, 195.0);
    addBrick(40.0, 350.0, 530.0, 175.0);
    addBrick(40.0, 380.0, 610.0, 190.0);
    addBrick(40.0, 420.0, 685.0, 210.0);
    addBrick(60.0, 440.0, 790.0, 220.0);
    addMovingBrick(50.0, 50.0, 450.0, 325.0,
        MovementDescriptor(-160.0, 0.0,
            legDuration: 4.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'OVER AND OUT';
}

class RampUpSpikes extends Level {
  RampUpSpikes()
      : super(600.0, 600.0, const Offset(95.0, 440.0),
            const Offset(530.0, 390.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(70.0, 380.0, 95.0, 190.0);
    addBrick(90.0, 350.0, 175.0, 175.0);
    addBrick(30.0, 20.0, 145.0, 360.0);
    addBrick(260.0, 380.0, 410.0, 190.0);
    addBrick(20.0, 20.0, 405.0, 410.0, BrickKind.deadly);
    addBrick(70.0, 20.0, 405.0, 390.0);
  }

  @override
  String get name => 'DON\'T STEP THERE';
}

class RampUpSpikesTwo extends Level {
  RampUpSpikesTwo()
      : super(600.0, 600.0, const Offset(95.0, 350.0),
            const Offset(510.0, 330.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 570.0, 300.0);
    addBrick(220.0, 320.0, 170.0, 160.0);
    addBrick(210.0, 320.0, 435.0, 160.0);
    addBrick(130.0, 20.0, 200.0, 330.0);
    addBrick(60.0, 20.0, 410.0, 330.0);
    addBrick(40.0, 20.0, 205.0, 350.0);
    addBrick(20.0, 20.0, 205.0, 370.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 415.0, 350.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 530.0, 345.0);
  }

  @override
  String get name => 'OR THERE';
}

class RampUpSpikesFive extends Level {
  RampUpSpikesFive()
      : super(640.0, 640.0, const Offset(85.0, 490.0),
            const Offset(70.0, 210.0)) {
    addBrick(60.0, 640.0, 30.0, 320.0);
    addBrick(60.0, 640.0, 610.0, 320.0);
    addBrick(520.0, 200.0, 320.0, 100.0);
    addBrick(450.0, 20.0, 285.0, 375.0);
    addBrick(340.0, 30.0, 230.0, 400.0);
    addBrick(210.0, 20.0, 165.0, 425.0);
    addBrick(20.0, 20.0, 455.0, 395.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 335.0, 425.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 190.0, 470.0, BrickKind.deadly);
    addBrick(90.0, 20.0, 180.0, 445.0);
    addBrick(360.0, 30.0, 400.0, 215.0);
    addBrick(40.0, 20.0, 560.0, 260.0, BrickKind.deadly);
    addBrick(170.0, 20.0, 495.0, 240.0);
    addBrick(20.0, 30.0, 230.0, 285.0, BrickKind.deadly);
    addBrick(100.0, 40.0, 270.0, 250.0);
    addBrick(70.0, 20.0, 185.0, 210.0);
  }

  @override
  String get name => 'OR ANYWHERE';
}
