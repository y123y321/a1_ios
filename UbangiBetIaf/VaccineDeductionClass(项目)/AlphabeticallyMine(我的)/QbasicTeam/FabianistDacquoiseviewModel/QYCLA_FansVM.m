
#import "QYCLA_FansVM.h"

@implementation QYCLA_FansVM


+ (void)joinFansSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/join") pamameters:@{kHMD("to_user_id"):userId} qySucHandler:^(id  _Nonnull responseObject) {
        [QYCLA_MGJRouter openURL:kHMD("fanstFreegiftViewshow") withUserInfo:@{@"time":responseObject[@"d"][kHMD("gift_duration")]} completion:nil];


        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)getFansListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/index") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        NSArray *list = [d objectForKey:@"list"];


        NSInteger page = [parm[@"page"] intValue];


        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];


        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(responseObject);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];
}

+ (void)getFansRankListPage:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/rank") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        NSArray *list = [d objectForKey:@"list"];


        NSInteger page = [parm[@"page"] intValue];


        NSInteger pagesize = [parm[kHMD("pagesize")] intValue];


        if (page == 1) {
            tableView.mj_footer.hidden = false;
        }
        if (list.count < pagesize) {
            tableView.mj_footer.hidden = true;
        }
        if (successHandler) {
            successHandler(responseObject);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [tableView.mj_header endRefreshing];
        [tableView.mj_footer endRefreshing];
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];

}

+ (void)getFansInfoSuc:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler qyParm_endRefresh:(void(^)(void))endRefresh tableView:(UITableView *)tableView{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/info") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        
        
        
        if (successHandler) {
            successHandler(responseObject);
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        if (tableView != nil) {
            [tableView.mj_header endRefreshing];
            [tableView.mj_footer endRefreshing];
        }
        if (endRefresh) {
            endRefresh();
        }
    } showLoading:false];

}

+ (void)fansAddSignInSuccessHandler:(NSDictionary *)parm qySucHandler:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/addSignIn") pamameters:parm qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];

}

+ (void)fansSignInInfoSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/signInInfo") pamameters:@{kHMD("to_user_id"):userId} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}
+ (void)fansSetNameInfoSuc:(NSString *)groupName qySucHandler:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/setName") pamameters:@{kHMD("group_name"):groupName} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}


+ (void)fansSetHideInfoSuc:(NSString *)userId qySucHandler:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/setFansGroupHide") pamameters:@{kHMD("to_user_id"):userId} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:true];
}

+ (void)getFansLevelInfoSuc:(void (^)(id result))successHandler{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/fansgroup/getFansGroupLevelConfig") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject);
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:false];

}


@end
