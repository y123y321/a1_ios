
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BindPhoneController : UIViewController

@property (nonatomic, assign) BOOL qyParm_isFromRegist;
@property (nonatomic, copy) NSString *qyParm_check_flg;


@property(nonatomic, assign) BOOL isQuick;

@property(nonatomic, strong) NSMutableDictionary *parms;
@property(nonatomic, copy) NSString *url;


@end

NS_ASSUME_NONNULL_END
