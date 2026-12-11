
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WHome3ViewModel : NSObject

+ (void)getPriceDataSuccessHandler:(void (^)(id result))successHandler;

+ (void)getHomeListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView;


@end

NS_ASSUME_NONNULL_END
