
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_GuildMemberVC : UIViewController

@property(nonatomic, strong) NSMutableArray *dataSource;
@property(nonatomic, copy) NSString *organization_user_id;
@property(nonatomic, copy) NSString *is_show_admin_role;
@property(nonatomic, copy) NSString *organization_id;

@property(nonatomic, copy) NSString *exit_desc;
@property (nonatomic , assign) NSInteger              exit_pay_coin;

@end

NS_ASSUME_NONNULL_END
