//
//  QYCLA_GameView.h
//  QYPUCT
//
//  Created by panda on 2/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>
#define TFaceView_Height 180
#define TFaceView_Margin 8
#define TFaceView_Page_Padding 15
#define TFaceView_Page_Height 30
#define TFaceView_Line_Height 0.5

NS_ASSUME_NONNULL_BEGIN


@interface YZEGameCell : UICollectionViewCell
@property (nonatomic, strong) SDAnimatedImageView *qyParm_face;
- (void)setData:(NSString *)data;
@end

@class QYCLA_GameView;
@protocol YZEGameViewDelegate <NSObject>
- (void)qyParm_gameView:(QYCLA_GameView *)qyParm_faceView didSelectItemAtIndexPath:(NSIndexPath *)indexPath;
@end

@interface QYCLA_GameView : UIView

@property (nonatomic, weak) id<YZEGameViewDelegate> delegate;
- (void)setData:(NSMutableArray *)data;
@end

NS_ASSUME_NONNULL_END
