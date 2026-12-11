
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_SearchHistoryView;
@protocol YZESearchHistoryViewDelagete <NSObject>

- (void)qyParm_historyView:(QYCLA_SearchHistoryView *)qyParm_historyView didClickToSearch:(NSString *)qyParm_searchString;

- (void)qyFunc_HotLabelData:(NSDictionary *)qyParm_dict;
- (void)qyFunc_deleteData;

@end

@interface QYCLA_SearchHistoryView : UIView

@property(nonatomic, assign) BOOL isRoom;
@property (nonatomic, copy) NSString *qyParm_tip;
@property (nonatomic, weak) id<YZESearchHistoryViewDelagete> delegate;

- (void)qyFunc_updateHistory;

@end

NS_ASSUME_NONNULL_END
