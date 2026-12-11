
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_BattleChooseTeamView;
@protocol YZEBattleChooseTeamViewDelegate <NSObject>

- (void)qyFunc_viewDidTouchToChooseTeamWithSeatNumber:(NSString *)seatNumber;

@end

@interface QYCLA_BattleChooseTeamView : UIView

@property (nonatomic, weak) id<YZEBattleChooseTeamViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
