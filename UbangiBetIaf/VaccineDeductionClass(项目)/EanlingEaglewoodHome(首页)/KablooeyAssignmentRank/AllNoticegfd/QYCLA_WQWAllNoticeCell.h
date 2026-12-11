
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class SWEETAllNoticeModel;

@interface QYCLA_WQWAllNoticeTopView : UIView
- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model;

- (void)qyFunc_setNull;

@property(nonatomic, copy) NSString *room_id;
@property(nonatomic, copy) NSString *user_id;

@end

@interface QYCLA_WQWAllNoticeTopCell : UITableViewCell
- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model;

- (void)qyFunc_setNull;

@end


@interface QYCLA_WQWAllNoticeCell : UITableViewCell
- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model;

@end

NS_ASSUME_NONNULL_END
