
#import "WHome3ViewModel.h"

@implementation WHome3ViewModel


+ (void)getPriceDataSuccessHandler:(void (^)(id _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getTechnicianLevel") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)getHomeListPage:(NSDictionary *)parm qySucHandler:(void (^)(id _Nonnull))successHandler qyParm_endRefresh:(nonnull void (^)(void))endRefresh tableView:(UITableView *)tableView{
    
   

}


@end
