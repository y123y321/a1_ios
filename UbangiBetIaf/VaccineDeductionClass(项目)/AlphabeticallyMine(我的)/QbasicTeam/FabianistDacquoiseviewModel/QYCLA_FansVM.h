
#import <Foundation/Foundation.h>
#import "QYCLA_FansteamModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_FansVM : NSObject

+ (void)joinFansSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler;

+ (void)getFansListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;
+ (void)getFansRankListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)getFansInfoSuc:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;

+ (void)fansAddSignInSuccessHandler:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler;

+ (void)fansSignInInfoSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler;
+ (void)fansSetNameInfoSuc:(NSString *)groupName qySucHandler:(void (^)(id result))successHandler;

+ (void)fansSetHideInfoSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler;

+ (void)getFansLevelInfoSuc:(void (^)(id result))successHandler;


@end

NS_ASSUME_NONNULL_END
