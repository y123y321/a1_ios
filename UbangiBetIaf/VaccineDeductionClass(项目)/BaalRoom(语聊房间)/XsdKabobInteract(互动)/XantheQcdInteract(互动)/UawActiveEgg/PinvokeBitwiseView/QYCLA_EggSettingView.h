
#import "QYCLA_BaseBottomTitleView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_EggSettingView : QYCLA_BaseBottomTitleView

@property (nonatomic, copy) void (^qyParm_noticeSuccessHandler)(NSString *notice_gift_flg);

- (void)qyFunc_setNoticeStatus:(NSString *)status;


@property(nonatomic, assign) NSInteger settingType;
@end

NS_ASSUME_NONNULL_END
