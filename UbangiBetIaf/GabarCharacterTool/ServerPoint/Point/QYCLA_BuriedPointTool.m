
#import "QYCLA_BuriedPointTool.h"
#import "QYCLA_BuriedPointModel.h"
#import <AFNetworking.h>

static NSString *kUDPointKey = @"WQWBuriedPointModelRand";

@implementation QYCLA_BuriedPointTool

+ (NSString *)returnDataBaseLocalPath{
    NSString * path = [WHCSqlite localPathWithModel:[QYCLA_BuriedPointModel class]];
    NSLog(@"localPath = %@",path);
    return path;
}

+ (void)insertPointRoomType:(PointRoomType)type{
    NSString *str = @"";


    switch (type) {
        case PointRoomPopupWindow:
            str = kHMD("first_popupwindow_enter_room");

            break;
        case PointRoomRecommend:
            str = kHMD("first_recommend_enter_room");

            break;
        case PointRoomTable:
            str = kHMD("party_table_enter_room");

            break;
        case PointRoomFriendEnter:
            str = kHMD("expansion_friend_enter_room");

            break;
        case PointRoomPageEnter:
            str = kHMD("personal_page_enter_room");

            break;
        case PointRoomBannerEnter:
            str = kHMD("banner_enter_room");

            break;
        case PointRoomInviteEnter:
            str = kHMD("message_invite_enter_room");

            break;
        case PointRoomRankListEnter:
            str = kHMD("party_list_enter_room");

            break;
        case PointRoomPushEnter:
            str = kHMD("push_enter_room");

            break;
        default:
            break;
    }
    [self insertData:str];
}

+ (void)insertPointType:(PointType)type{
    NSString *str = @"";


    switch (type) {
        case PointPat:
            str = kHMD("online_new_user_pat");

            break;
        case PointFindSing:
            str = kHMD("find_unbridled_sing");

            break;
        case PointFindGame:
            str = kHMD("find_game_openblack");

            break;
        case PointMusicQuickMatch:
            str = kHMD("unbridled_sing_quick_match");

            break;
        case PointGameQuickOrder:
            str = kHMD("game_openblack_quick_order");

            break;
        case PointMineParty:
            str = kHMD("mine_individual_party");

            break;
        case PointHostAuthentication:
            str = kHMD("mine_host_authentication");

            break;
        case PointFrontPage:
            str = kHMD("front_page");

            break;
        case PointConfession_2:
            str = kHMD("confession_2");

            break;
        case PointConfession_1:
            str = kHMD("find_express_wall");

            break;
        default:
            break;
    }
    [self insertData:str];
}


+ (void)insertData:(NSString *)str {
    NSInteger rand = [[NSUserDefaults standardUserDefaults] integerForKey:kUDPointKey] + 1;

    QYCLA_BuriedPointModel *model = [QYCLA_BuriedPointModel yy_modelWithDictionary:@{kHMD("page_id"):str,

                            @"rand":@(rand).stringValue,
                            @"action_category":@"enter",
        @"action_time":[NSString qyFunc_getCurrentTimeStamp]}];
    model.app_id = kHMD("tt46649077");

    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    model.user_id = user.user_id;
    model.user_create_time = user.user_create_time;
    [WHCSqlite insert:model];
}



+ (void)insertPointData:(NSDictionary *)dic {
    QYCLA_BuriedPointModel *model = [QYCLA_BuriedPointModel yy_modelWithDictionary:dic];
    model.app_id = kHMD("tt46649077");

    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    model.user_id = user.user_id;
    model.user_create_time = user.user_create_time;
    [WHCSqlite insert:model];
    
    NSArray *arr = [WHCSqlite query:[QYCLA_BuriedPointModel class] where:kHMD("action_category = 'leave'")];

    if (arr.count > 50) {
        [self uploadPointData];
    }
}


+ (void)insertPointData:(NSString *)pageId isLeave:(BOOL)isLeave{
    NSUserDefaults *def = [NSUserDefaults standardUserDefaults];
    NSInteger rand = 10000000;
    if (!isLeave) {
        if ([def integerForKey:kUDPointKey]) {
            rand = [def integerForKey:kUDPointKey] + 1;
        }
        [def setInteger:rand forKey:kUDPointKey];
        [def synchronize];
    }else{
        NSArray *arr = [WHCSqlite query:[QYCLA_BuriedPointModel class] where:[NSString stringWithFormat:@"page_id = '%@'",pageId] order:@"by rand desc" limit:@"1"];
        if (arr.count > 0) {
            QYCLA_BuriedPointModel *mode = arr[0];
            rand = mode.rand.integerValue;
        }else{
            rand = [def integerForKey:kUDPointKey];
        }
    }
    
    [QYCLA_BuriedPointTool insertPointData:@{kHMD("page_id"):pageId,

                                          @"rand":@(rand).stringValue,
                                          @"action_category":isLeave
                                          ?kHMD("leave"):kHMD("enter"),

                                          @"action_time":[NSString qyFunc_getCurrentTimeStamp]
    }];
}













+ (void)uploadPointData {
    NSArray *arr = [WHCSqlite query:[QYCLA_BuriedPointModel class]];
    if (arr.count == 0) {
        return;
    }
    
    
    AFHTTPSessionManager *mgr = [AFHTTPSessionManager manager];
    mgr.responseSerializer = [AFJSONResponseSerializer serializerWithReadingOptions:NSJSONReadingAllowFragments];
    mgr.securityPolicy = [AFSecurityPolicy policyWithPinningMode:AFSSLPinningModeNone];
    mgr.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/json", @"text/plain", @"text/html", @"multipart/form-data", @"image/webp", @"*/*", @"application/xml", @"application/xhtml+xml", nil];
    NSString *time = [NSString qyFunc_getCurrentTimeStamp];
    [mgr.requestSerializer setValue:time forHTTPHeaderField:kHMD("sign-timestamp")];

    
    NSString *first = [NSString stringWithFormat:@"%@_MSGCHOpDQ94WfbRk",time];
    first = [first md5String];

    [mgr.requestSerializer setValue:first forHTTPHeaderField:kHMD("sign-value")];
    [mgr.requestSerializer setValue:kHMD("tt46649077") forHTTPHeaderField:kHMD("public-app-id")];

    
    
    NSMutableDictionary *dic = [[NSMutableDictionary alloc]init];
    [dic setObject:kHMD("tt46649077") forKey:kHMD("app_id")];

    
    NSMutableArray *arrr2 = [NSMutableArray array];
    for (QYCLA_BuriedPointModel *model2 in arr) {
        [arrr2 addObject:[model2 yy_modelToJSONObject]];
    }
    
    [dic setObject:[arrr2 yy_modelToJSONString] forKey:kHMD("data_list")];


//    NSString *url ;
//#ifdef DEBUG
//    url  = [NSString stringWithFormat:@"http://page_data.dev.%@.cn",@"yushangls"];
//#else
//    url  = [NSString stringWithFormat:@"http://page_data.%@.cn",@"yushangls"];
//#endif
//
//    [mgr POST:kstrForMat(url,kHMD("?action=batchUpload")) parameters:dic headers:nil progress:^(NSProgress * _Nonnull uploadProgress) {
//
//    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
//        [WHCSqlite clear:[QYCLA_BuriedPointModel class]];
//    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
//    }];
}

@end
