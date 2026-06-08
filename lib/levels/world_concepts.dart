import 'dart:ui';

import '../engine/level.dart';
import '../engine/movement.dart';

class RampUpLearnToSwimOne extends Level {
  RampUpLearnToSwimOne()
      : super(700.0, 700.0, const Offset(100.0, 485.0), const Offset(610.0, 440.0)) {
    addBrick(700.0, 230.0, 350.0, 115.0);
    addBrick(190.0, 200.0, 95.0, 330.0);
    addBrick(80.0, 270.0, 40.0, 565.0);
    addBrick(80.0, 270.0, 660.0, 565.0);
    addBrick(180.0, 200.0, 610.0, 330.0);
    addBrick(110.0, 310.0, 355.0, 545.0);
    addBrick(50.0, 110.0, 215.0, 285.0);
    addBrick(60.0, 40.0, 270.0, 250.0);
    addBrick(60.0, 40.0, 430.0, 250.0);
    addBrick(60.0, 70.0, 490.0, 265.0);
    addBrick(70.0, 30.0, 355.0, 375.0);
    addBrick(30.0, 20.0, 360.0, 350.0);
    addBrick(20.0, 20.0, 200.0, 350.0);
    addBrick(20.0, 30.0, 250.0, 285.0);
    addBrick(30.0, 20.0, 315.0, 240.0);
    addBrick(20.0, 20.0, 390.0, 240.0);
    addBrick(20.0, 20.0, 450.0, 280.0);
    addBrick(20.0, 40.0, 510.0, 320.0);
    addBrick(10.0, 20.0, 495.0, 310.0);
    addBrick(20.0, 10.0, 200.0, 365.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 225.0, 345.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 250.0, 305.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 280.0, 275.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 315.0, 255.0, BrickKind.deadly);
    addBrick(50.0, 10.0, 355.0, 235.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 390.0, 255.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 420.0, 275.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 450.0, 295.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 475.0, 305.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 495.0, 325.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 510.0, 345.0, BrickKind.deadly);
    addBrick(10.0, 130.0, 295.0, 635.0);
    addBrick(10.0, 110.0, 415.0, 600.0);
    addBrick(10.0, 100.0, 85.0, 595.0);
    addBrick(10.0, 150.0, 615.0, 615.0);
    addBrick(10.0, 50.0, 605.0, 615.0);
    addWater(700.0, 420.0, 350.0, 210.0);
  }

  @override
  String get name => 'LEARN TO SWIM';
}

class RampUpJumpers extends Level {
  RampUpJumpers()
      : super(620.0, 600.0, const Offset(85.0, 355.0), const Offset(540.0, 325.0)) {
    addBrick(60.0, 600.0, 30.0, 300.0);
    addBrick(60.0, 600.0, 590.0, 300.0);
    addBrick(110.0, 270.0, 115.0, 135.0);
    addBrick(60.0, 310.0, 250.0, 155.0);
    addBrick(60.0, 310.0, 360.0, 155.0);
    addBrick(120.0, 310.0, 500.0, 155.0);
    addBrick(50.0, 260.0, 195.0, 130.0, BrickKind.deadly);
    addBrick(50.0, 300.0, 305.0, 150.0, BrickKind.deadly);
    addBrick(50.0, 300.0, 415.0, 150.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 485.0, 320.0);
    addBrick(50.0, 20.0, 85.0, 280.0);
    addBrick(20.0, 100.0, 70.0, 475.0);
    addVerticalJumper(195.0, 250.0, 1.25, 0.75, 140.0);
    addVerticalJumper(305.0, 290.0, 0.25, 1.75, 160.0);
    addVerticalJumper(415.0, 290.0, 0.75, 1.25, 180.0);
  }

  @override
  String get name => 'BEWARE THE JUMPERS';
}

class RampUpStickiness extends Level {
  RampUpStickiness()
      : super(680.0, 740.0, const Offset(80.0, 320.0), const Offset(80.0, 505.0)) {
    addBrick(60.0, 740.0, 30.0, 370.0);
    addBrick(40.0, 20.0, 80.0, 270.0);
    addBrick(60.0, 740.0, 650.0, 370.0);
    addBrick(60.0, 20.0, 90.0, 480.0);
    addBrick(90.0, 280.0, 215.0, 140.0);
    addBrick(100.0, 280.0, 360.0, 140.0);
    addBrick(100.0, 610.0, 570.0, 305.0);
    addBrick(100.0, 50.0, 210.0, 465.0);
    addBrick(100.0, 50.0, 360.0, 465.0);
    addBrick(30.0, 400.0, 505.0, 380.0, BrickKind.sticky);
    addBrick(30.0, 190.0, 425.0, 425.0, BrickKind.sticky);
    addBrick(280.0, 130.0, 480.0, 675.0);
    addBrick(150.0, 30.0, 445.0, 595.0, BrickKind.sticky);
    addBrick(40.0, 30.0, 390.0, 505.0);
    addBrick(40.0, 30.0, 430.0, 265.0);
    addBrick(50.0, 90.0, 315.0, 695.0);
    addBrick(110.0, 30.0, 235.0, 725.0);
    addBrick(20.0, 30.0, 280.0, 695.0);
    addBrick(30.0, 20.0, 325.0, 640.0);
    addBrick(10.0, 180.0, 515.0, 90.0);
    addBrick(20.0, 60.0, 420.0, 220.0);
    addBrick(10.0, 40.0, 415.0, 170.0);
    addBrick(20.0, 110.0, 400.0, 385.0);
    addBrick(30.0, 130.0, 155.0, 215.0);
    addBrick(60.0, 20.0, 210.0, 290.0);
    addBrick(60.0, 20.0, 230.0, 430.0);
    addBrick(50.0, 30.0, 365.0, 425.0);
    addBrick(20.0, 50.0, 70.0, 445.0);
    addBrick(20.0, 70.0, 70.0, 225.0);
    addBrick(50.0, 10.0, 245.0, 705.0);
    addBrick(10.0, 70.0, 65.0, 705.0);
    addBrick(10.0, 70.0, 505.0, 145.0);
  }

  @override
  String get name => 'STICKY';
}

class RampUpFunSeven extends Level {
  RampUpFunSeven()
      : super(600.0, 720.0, const Offset(115.0, 575.0), const Offset(515.0, 310.0)) {
    addBrick(70.0, 720.0, 565.0, 360.0);
    addBrick(70.0, 720.0, 35.0, 360.0);
    addBrick(100.0, 30.0, 120.0, 515.0);
    addBrick(260.0, 30.0, 400.0, 445.0);
    addBrick(140.0, 20.0, 140.0, 340.0);
    addBrick(70.0, 300.0, 495.0, 150.0);
    addBrick(30.0, 20.0, 370.0, 470.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 450.0, 470.0, BrickKind.deadly);
    addBrick(80.0, 20.0, 110.0, 490.0);
    addBrick(30.0, 10.0, 85.0, 475.0);
    addBrick(10.0, 10.0, 155.0, 495.0);
    addBrick(20.0, 20.0, 180.0, 520.0);
    addBrick(80.0, 20.0, 110.0, 320.0);
    addBrick(50.0, 20.0, 95.0, 300.0);
    addBrick(30.0, 290.0, 85.0, 145.0);
    addBrick(20.0, 190.0, 80.0, 625.0);
    addBrick(30.0, 10.0, 165.0, 325.0);
    addBrick(10.0, 10.0, 125.0, 305.0);
    addBrick(140.0, 20.0, 460.0, 420.0);
    addBrick(70.0, 10.0, 330.0, 425.0);
    addBrick(90.0, 10.0, 470.0, 405.0);
    addBrick(10.0, 60.0, 95.0, 680.0);
    addBrick(10.0, 50.0, 525.0, 680.0);
    addBrick(10.0, 150.0, 105.0, 75.0);
    addBrick(20.0, 70.0, 450.0, 265.0);
    addMovingBrick(50.0, 30.0, 395.0, 285.0, MovementDescriptor(-75.0, 0.0, legDuration: 2.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'UNDER THE LEDGE';
}

class RampUpHotLavaCrossing extends Level {
  RampUpHotLavaCrossing()
      : super(720.0, 640.0, const Offset(80.0, 380.0), const Offset(645.0, 500.0)) {
    addBrick(60.0, 640.0, 30.0, 320.0);
    addBrick(60.0, 30.0, 90.0, 315.0);
    addBrick(60.0, 640.0, 690.0, 320.0);
    addBrick(60.0, 180.0, 360.0, 280.0);
    addBrick(50.0, 20.0, 635.0, 475.0);
    addBrick(30.0, 30.0, 75.0, 285.0);
    addBrick(30.0, 30.0, 645.0, 450.0);
    addBrick(600.0, 190.0, 360.0, 95.0);
    addBrick(270.0, 30.0, 195.0, 205.0, BrickKind.deadly);
    addBrick(270.0, 110.0, 525.0, 245.0);
    addBrick(270.0, 30.0, 525.0, 315.0, BrickKind.deadly);
    addBrick(10.0, 90.0, 65.0, 525.0);
    addBrick(10.0, 70.0, 655.0, 385.0);
    addMovingBrick(40.0, 20.0, 160.0, 250.0, MovementDescriptor(0.0, 120.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 225.0, 370.0, MovementDescriptor(0.0, -120.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 290.0, 250.0, MovementDescriptor(0.0, 120.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 430.0, 360.0, MovementDescriptor(0.0, 120.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 495.0, 480.0, MovementDescriptor(0.0, -120.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 560.0, 360.0, MovementDescriptor(0.0, 120.0, legDuration: 2.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'HOT LAVA';
}

class GumOne extends Level {
  GumOne()
      : super(700.0, 700.0, const Offset(95.0, 415.0), const Offset(460.0, 605.0)) {
    addBrick(80.0, 700.0, 40.0, 350.0);
    addBrick(80.0, 700.0, 660.0, 350.0);
    addBrick(540.0, 40.0, 350.0, 680.0);
    addBrick(90.0, 60.0, 125.0, 340.0);
    addBrick(80.0, 30.0, 485.0, 575.0);
    addBrick(30.0, 100.0, 430.0, 610.0);
    addBrick(70.0, 20.0, 450.0, 510.0);
    addBrick(150.0, 20.0, 545.0, 490.0);
    addBrick(70.0, 20.0, 545.0, 550.0);
    addBrick(20.0, 10.0, 535.0, 565.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 610.0, 640.0);
    addBrick(30.0, 20.0, 585.0, 650.0);
    addBrick(20.0, 60.0, 90.0, 630.0);
    addBrick(10.0, 40.0, 85.0, 580.0);
    addBrick(40.0, 20.0, 120.0, 650.0);
    addBrick(30.0, 10.0, 155.0, 655.0);
    addBrick(30.0, 10.0, 605.0, 475.0);
    addBrick(10.0, 20.0, 615.0, 460.0);
    addBrick(10.0, 30.0, 410.0, 645.0);
    addBrick(30.0, 10.0, 390.0, 655.0);
    addCannon(160.0, 395.0, 0.0, 90.0, 1.5);
    addMovingBrick(70.0, 20.0, 330.0, 510.0, MovementDescriptor(0.0, -100.0, legDuration: 2.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'WHAT\'S THAT?';
}

class RampUpFunThirtyFour extends Level {
  RampUpFunThirtyFour()
      : super(720.0, 720.0, const Offset(240.0, 270.0), const Offset(195.0, 525.0)) {
    addBrick(720.0, 220.0, 360.0, 110.0);
    addBrick(220.0, 90.0, 110.0, 265.0);
    addBrick(330.0, 100.0, 555.0, 270.0);
    addBrick(320.0, 200.0, 160.0, 410.0);
    addBrick(240.0, 270.0, 600.0, 455.0);
    addBrick(180.0, 210.0, 90.0, 615.0);
    addBrick(540.0, 130.0, 450.0, 655.0);
    addBrick(30.0, 20.0, 195.0, 580.0);
    addBrick(50.0, 20.0, 455.0, 580.0);
    addBrick(60.0, 50.0, 350.0, 420.0);
    addBrick(10.0, 50.0, 385.0, 420.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 240.0, 300.0);
    addBrick(50.0, 20.0, 365.0, 230.0);
    addWingsPowerup(280.0, 230.0);
  }

  @override
  String get name => 'TAP TO FLAP';
}

class RampUpAmphibious extends Level {
  RampUpAmphibious()
      : super(600.0, 900.0, const Offset(110.0, 765.0), const Offset(335.0, 715.0)) {
    addBrick(60.0, 900.0, 30.0, 450.0);
    addBrick(60.0, 900.0, 570.0, 450.0);
    addBrick(30.0, 520.0, 300.0, 640.0);
    addBrick(100.0, 650.0, 490.0, 325.0);
    addBrick(120.0, 170.0, 120.0, 630.0);
    addBrick(110.0, 110.0, 230.0, 390.0);
    addBrick(380.0, 240.0, 250.0, 120.0);
    addBrick(70.0, 20.0, 505.0, 660.0);
    addBrick(40.0, 100.0, 200.0, 665.0);
    addBrick(40.0, 90.0, 265.0, 490.0);
    addBrick(20.0, 30.0, 275.0, 550.0);
    addBrick(20.0, 30.0, 190.0, 600.0);
    addBrick(20.0, 40.0, 70.0, 525.0);
    addBrick(20.0, 160.0, 70.0, 320.0);
    addBrick(30.0, 60.0, 160.0, 435.0);
    addBrick(40.0, 20.0, 230.0, 325.0);
    addBrick(30.0, 50.0, 95.0, 265.0);
    addBrick(30.0, 20.0, 425.0, 250.0);
    addBrick(30.0, 180.0, 425.0, 435.0);
    addBrick(30.0, 260.0, 330.0, 575.0);
    addBrick(20.0, 20.0, 325.0, 435.0);
    addBrick(30.0, 30.0, 160.0, 480.0, BrickKind.deadly);
    addBrick(160.0, 20.0, 250.0, 250.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 200.0, 325.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 260.0, 325.0, BrickKind.deadly);
    addBrick(20.0, 60.0, 400.0, 375.0, BrickKind.deadly);
    addBrick(20.0, 80.0, 355.0, 540.0, BrickKind.deadly);
    addBrick(50.0, 30.0, 370.0, 675.0);
    addBrick(20.0, 110.0, 530.0, 725.0);
    addBrick(20.0, 30.0, 355.0, 645.0);
    addWater(600.0, 640.0, 300.0, 320.0);
  }

  @override
  String get name => 'AMPHIBIOUS';
}

class RampUpFunTwentyEight extends Level {
  RampUpFunTwentyEight()
      : super(640.0, 640.0, const Offset(105.0, 300.0), const Offset(555.0, 255.0)) {
    addBrick(500.0, 240.0, 320.0, 120.0);
    addBrick(70.0, 640.0, 35.0, 320.0);
    addBrick(70.0, 640.0, 605.0, 320.0);
    addBrick(90.0, 300.0, 115.0, 490.0);
    addBrick(30.0, 230.0, 260.0, 355.0);
    addBrick(30.0, 230.0, 430.0, 355.0);
    addBrick(110.0, 90.0, 215.0, 595.0);
    addBrick(80.0, 320.0, 530.0, 480.0);
    addBrick(140.0, 220.0, 345.0, 350.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 80.0, 330.0);
    addBrick(20.0, 30.0, 560.0, 305.0);
    addBrick(150.0, 30.0, 345.0, 625.0);
    addBrick(70.0, 90.0, 455.0, 595.0);
    addBrick(20.0, 20.0, 280.0, 600.0);
    addBrick(20.0, 20.0, 410.0, 600.0);
    addWingsPowerup(205.0, 250.0);
    addVerticalJumper(305.0, 450.0, 0.5, 0.5, 120.0);
    addVerticalJumper(345.0, 450.0, 0.25, 0.75, 140.0);
    addVerticalJumper(385.0, 450.0, 0.75, 0.25, 120.0);
  }

  @override
  String get name => 'BUT I CAN FLY';
}

class RampUpSimpleStuffTwo extends Level {
  RampUpSimpleStuffTwo()
      : super(600.0, 700.0, const Offset(370.0, 590.0), const Offset(85.0, 360.0)) {
    addBrick(70.0, 700.0, 35.0, 350.0);
    addBrick(70.0, 700.0, 565.0, 350.0);
    addBrick(280.0, 180.0, 210.0, 610.0);
    addBrick(50.0, 20.0, 375.0, 530.0);
    addBrick(50.0, 20.0, 505.0, 440.0);
    addBrick(60.0, 20.0, 345.0, 360.0);
    addBrick(20.0, 170.0, 305.0, 435.0);
    addBrick(190.0, 40.0, 435.0, 240.0, BrickKind.deadly);
    addBrick(110.0, 270.0, 285.0, 135.0);
    addMovingBrick(50.0, 20.0, 350.0, 300.0, MovementDescriptor(135.0, 0.0, legDuration: 3.5, ease: Ease.sineInOut));
    addBrick(10.0, 80.0, 525.0, 635.0);
    addBrick(10.0, 30.0, 355.0, 685.0);
    addBrick(60.0, 310.0, 200.0, 155.0);
    addBrick(100.0, 350.0, 120.0, 175.0);
    addBrick(30.0, 30.0, 85.0, 505.0);
    addBrick(20.0, 20.0, 80.0, 480.0);
    addBrick(190.0, 220.0, 435.0, 110.0);
    addThwomp(250.0, 290.0, 2.0, 1.0);
    addThwomp(190.0, 330.0, 1.0, 2.0);
    addThwomp(130.0, 370.0, 1.5, 1.5);
  }

  @override
  String get name => 'SMASHERS';
}

class RampUpStuffThree extends Level {
  RampUpStuffThree()
      : super(600.0, 700.0, const Offset(95.0, 535.0), const Offset(85.0, 205.0)) {
    addBrick(70.0, 700.0, 35.0, 350.0);
    addBrick(70.0, 700.0, 565.0, 350.0);
    addBrick(70.0, 20.0, 105.0, 480.0);
    addBrick(110.0, 90.0, 395.0, 445.0);
    addBrick(380.0, 20.0, 260.0, 390.0);
    addBrick(270.0, 30.0, 205.0, 415.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 90.0, 460.0);
    addBrick(220.0, 20.0, 420.0, 690.0);
    addBrick(20.0, 120.0, 355.0, 320.0, BrickKind.deadly);
    addBrick(20.0, 120.0, 235.0, 250.0, BrickKind.deadly);
    addBrick(230.0, 20.0, 255.0, 180.0, BrickKind.deadly);
    addBrick(70.0, 20.0, 105.0, 180.0);
    addBrick(20.0, 120.0, 125.0, 320.0, BrickKind.deadly);
    addBrick(330.0, 50.0, 235.0, 145.0, BrickKind.deadly);
    addBrick(360.0, 60.0, 250.0, 90.0, BrickKind.deadly);
    addBrick(390.0, 60.0, 265.0, 30.0, BrickKind.deadly);
    addMovingBrick(30.0, 20.0, 180.0, 480.0, MovementDescriptor(35.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 305.0, 480.0, MovementDescriptor(-35.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 490.0, 480.0, MovementDescriptor(0.0, -180.0, legDuration: 2.0, ease: Ease.sineInOut));
    addThwomp(395.0, 510.0, 1.0, 1.0);
    final cannon0 = addCannon(395.0, 215.0, 170.0);
    addMoveAction(cannon0, MovementDescriptor(0.0, 130.0, legDuration: 1.75, ease: Ease.sineInOut));
    final cannon1 = addCannon(295.0, 215.0, 170.0);
    addMoveAction(cannon1, MovementDescriptor(0.0, 130.0, legDuration: 1.75, ease: Ease.sineInOut));
    final cannon2 = addCannon(195.0, 215.0, 170.0);
    addMoveAction(cannon2, MovementDescriptor(0.0, 130.0, legDuration: 1.75, ease: Ease.sineInOut));
  }

  @override
  String get name => 'FANCY MACHINES';
}

class RampUpFunEighteen extends Level {
  RampUpFunEighteen()
      : super(700.0, 700.0, const Offset(190.0, 560.0), const Offset(55.0, 310.0)) {
    addBrick(40.0, 700.0, 20.0, 350.0);
    addBrick(40.0, 700.0, 680.0, 350.0);
    addBrick(20.0, 180.0, 160.0, 610.0);
    addBrick(90.0, 20.0, 195.0, 510.0);
    addBrick(490.0, 20.0, 415.0, 690.0);
    addBrick(20.0, 40.0, 250.0, 520.0);
    addBrick(80.0, 60.0, 300.0, 530.0);
    addBrick(120.0, 90.0, 280.0, 635.0);
    addBrick(50.0, 80.0, 195.0, 640.0);
    addBrick(440.0, 20.0, 370.0, 490.0, BrickKind.deadly);
    addBrick(30.0, 50.0, 355.0, 655.0);
    addBrick(40.0, 30.0, 390.0, 665.0);
    addBrick(30.0, 10.0, 425.0, 675.0);
    addBrick(110.0, 20.0, 555.0, 575.0);
    addBrick(20.0, 90.0, 600.0, 520.0);
    addBrick(220.0, 10.0, 550.0, 675.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 490.0, 585.0);
    addBrick(90.0, 20.0, 615.0, 370.0);
    addBrick(20.0, 60.0, 560.0, 390.0);
    addBrick(110.0, 160.0, 605.0, 280.0, BrickKind.deadly);
    addBrick(20.0, 170.0, 265.0, 395.0, BrickKind.deadly);
    addBrick(20.0, 90.0, 160.0, 245.0, BrickKind.deadly);
    addBrick(620.0, 200.0, 350.0, 100.0, BrickKind.deadly);
    addBrick(20.0, 70.0, 540.0, 235.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 520.0, 225.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 500.0, 215.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 585.0, 390.0);
    addBrick(110.0, 20.0, 95.0, 290.0);
    addBrick(20.0, 20.0, 140.0, 310.0);
    addBrick(20.0, 130.0, 140.0, 605.0);
    addBrick(20.0, 50.0, 120.0, 635.0);
    addBrick(10.0, 210.0, 45.0, 595.0);
    addBrick(110.0, 80.0, 95.0, 240.0, BrickKind.deadly);
    addBrick(20.0, 70.0, 285.0, 445.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 310.0, 470.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 330.0, 475.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 300.0, 450.0, BrickKind.deadly);
    addBrick(10.0, 50.0, 280.0, 385.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 245.0, 455.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 225.0, 475.0, BrickKind.deadly);
    addCannon(345.0, 575.0, 0.0, 90.0, 2.0);
    addCannon(545.0, 435.0, 135.0, -135.0, 2.0);
    final movingCannon = addCannon(380.0, 230.0, 180.0);
    addMoveAction(movingCannon, MovementDescriptor(0.0, 175.0, legDuration: 1.5, ease: Ease.sineInOut));
    addCannon(225.0, 230.0, 90.0, 180.0, 2.0);
  }

  @override
  String get name => 'CAREFUL WHERE YOU SPIT';
}

class RampUpFunFive extends Level {
  RampUpFunFive()
      : super(720.0, 600.0, const Offset(230.0, 485.0), const Offset(225.0, 270.0)) {
    addBrick(210.0, 600.0, 615.0, 300.0);
    addBrick(210.0, 600.0, 105.0, 300.0);
    addBrick(90.0, 110.0, 255.0, 380.0);
    addBrick(90.0, 100.0, 255.0, 210.0);
    addBrick(20.0, 140.0, 430.0, 450.0, BrickKind.deadly);
    addBrick(20.0, 160.0, 430.0, 240.0, BrickKind.deadly);
    addBrick(70.0, 130.0, 475.0, 225.0);
    addBrick(300.0, 80.0, 360.0, 560.0);
    addBrick(300.0, 160.0, 360.0, 80.0);
    addBrick(70.0, 110.0, 475.0, 465.0);
    addBrick(20.0, 20.0, 500.0, 400.0);
    addBrick(20.0, 20.0, 410.0, 510.0, BrickKind.deadly);
    addBrick(120.0, 20.0, 360.0, 170.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 220.0, 510.0);
    addBrick(30.0, 20.0, 225.0, 315.0);
    addBrick(20.0, 110.0, 310.0, 380.0, BrickKind.deadly);
    addBrick(20.0, 80.0, 310.0, 220.0, BrickKind.deadly);
    addMovingBrick(70.0, 20.0, 370.0, 205.0, MovementDescriptor(0.0, 220.0, legDuration: 3.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'ELEVATOR OF DOOM';
}

class RampUpFunTwentyFive extends Level {
  RampUpFunTwentyFive()
      : super(600.0, 600.0, const Offset(150.0, 255.0), const Offset(285.0, 505.0)) {
    addBrick(30.0, 70.0, 115.0, 235.0);
    addBrick(250.0, 200.0, 225.0, 100.0);
    addBrick(140.0, 390.0, 420.0, 195.0);
    addBrick(160.0, 30.0, 180.0, 285.0);
    addBrick(30.0, 160.0, 160.0, 380.0);
    addBrick(110.0, 30.0, 295.0, 365.0);
    addBrick(270.0, 30.0, 280.0, 475.0);
    addBrick(30.0, 40.0, 275.0, 440.0);
    addBrick(190.0, 30.0, 365.0, 555.0);
    addBrick(110.0, 30.0, 405.0, 405.0);
    addBrick(30.0, 180.0, 475.0, 480.0);
    addBrick(30.0, 80.0, 255.0, 530.0);
    addBrick(80.0, 10.0, 310.0, 205.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 235.0, 365.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 345.0, 390.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 455.0, 430.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 455.0, 530.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 180.0, 450.0, BrickKind.deadly);
    addBrick(10.0, 170.0, 95.0, 85.0);
    addBrick(10.0, 320.0, 495.0, 160.0);
    addWingsPowerup(200.0, 215.0);
  }

  @override
  String get name => 'A BIRD IN A CAGE';
}

class RampUpMix extends Level {
  RampUpMix()
      : super(860.0, 680.0, const Offset(90.0, 295.0), const Offset(785.0, 485.0)) {
    addBrick(60.0, 680.0, 30.0, 340.0);
    addBrick(80.0, 270.0, 100.0, 135.0);
    addBrick(100.0, 290.0, 230.0, 145.0);
    addBrick(30.0, 30.0, 340.0, 295.0);
    addCirclingBrick(10.0, 10.0, 340.0, 295.0, CircularMovementDescriptor(30.0, revolutionDuration: 1.5, startAngleDegrees: 0.0, clockwise: false));
    addBrick(40.0, 300.0, 425.0, 150.0);
    addBrick(20.0, 330.0, 500.0, 165.0);
    addBrick(80.0, 300.0, 550.0, 150.0);
    addBrick(20.0, 330.0, 600.0, 165.0);
    addMovingBrick(40.0, 30.0, 670.0, 340.0, MovementDescriptor(0.0, 150.0, legDuration: 2.5, ease: Ease.sineInOut));
    addBrick(20.0, 20.0, 235.0, 300.0, BrickKind.deadly);
    addBrick(50.0, 680.0, 835.0, 340.0);
    addBrick(70.0, 470.0, 775.0, 235.0);
    addBrick(30.0, 30.0, 745.0, 485.0);
    addThwomp(425.0, 320.0, 1.0, 0.5);
    addBrick(80.0, 20.0, 550.0, 310.0, BrickKind.deadly);
    addVerticalJumper(525.0, 310.0, 1.0, 1.0);
    addVerticalJumper(550.0, 310.0, 0.5, 1.5);
    addVerticalJumper(575.0, 310.0, 1.5, 0.5);
    addBrick(10.0, 90.0, 65.0, 520.0);
    addBrick(10.0, 20.0, 65.0, 440.0);
    addBrick(10.0, 30.0, 75.0, 530.0);
    addBrick(10.0, 40.0, 735.0, 140.0);
    addBrick(10.0, 30.0, 285.0, 145.0);
    addBrick(10.0, 30.0, 805.0, 665.0);
  }

  @override
  String get name => 'TIME IT';
}
