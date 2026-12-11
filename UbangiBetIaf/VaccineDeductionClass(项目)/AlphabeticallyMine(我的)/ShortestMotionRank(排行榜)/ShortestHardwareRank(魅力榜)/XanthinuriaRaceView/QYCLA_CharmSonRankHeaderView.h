
#import <UIKit/UIKit.h>
#import "QYCLA_SonRankModel.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_CharmSonRankHeaderView : UIView
@property (nonatomic, assign) BOOL qyParm_donotShowRank;

- (void)qyFunc_setViewDataWithArray:(NSArray <QYCLA_SonRankModel *> *)array;


@end

NS_ASSUME_NONNULL_END
