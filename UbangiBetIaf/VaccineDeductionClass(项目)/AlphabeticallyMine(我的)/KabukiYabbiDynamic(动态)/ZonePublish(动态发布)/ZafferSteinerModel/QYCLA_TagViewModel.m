

#import "QYCLA_TagViewModel.h"

@implementation XZTagModel


@end

@implementation WPostsMoodModel


@end



@implementation QYCLA_TagViewModel

+ (void)GetTagType:(XZTagType)tagType withKey:(NSString *)key qySucHandler:(void (^)(NSArray * _Nonnull))successHandler {
    
    NSMutableDictionary *dict = @{}.mutableCopy;
    dict[@"type"] = @(tagType);

    if (key.isNotBlank) {
        dict[kHMD("search_key")] = key;

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/gettag") pamameters:dict qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = [[responseObject objectForKey:@"d"] objectForKey:@"list"];


        
        NSMutableArray *cofigS = @[].mutableCopy;
        [list enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [cofigS addObject:kstrForMat(@"#", obj)];


        }];
        if (successHandler) {
            successHandler(cofigS);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

+ (void)GetDynamicSuccessHandler:(void (^)(NSArray * _Nonnull))successHandler {
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/getTagV3") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = [[responseObject objectForKey:@"d"] objectForKey:@"list"];


        
        NSArray *json = [NSArray yy_modelArrayWithClass:[XZTagModel class] json:list.yy_modelToJSONString];
        
        if (successHandler) {
            successHandler(json);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)GetTagDetailWithID:(NSString *)tagId qySucHandler:(void (^)(XZTagModel * _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/gettagdetail") pamameters:@{kHMD("tag_id"):tagId} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *list = [[responseObject objectForKey:@"d"] objectForKey:@"list"];


        if (successHandler) {
            successHandler([XZTagModel yy_modelWithDictionary:list]);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}

+ (void)CreatTagWithTitle:(NSString *)content qySucHandler:(void (^)())successHandler {
    
    content = [content stringByReplacingOccurrencesOfString:@"#" withString:@""];


    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/addtag") pamameters:@{@"content":content} qySucHandler:^(id  _Nonnull responseObject) {


        
        if (successHandler) {
            successHandler();
        }
        [Toast showTipsViewWithString:@"创建成功~"];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)CreatHotSuccessHandler:(void (^)(NSArray * _Nonnull,NSArray <NSDictionary *>*datas))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/search") pamameters:@{@"type":@5} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][kHMD("tag")];


        NSMutableArray *titles = @[].mutableCopy;
        [list enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            [titles addObject:obj[kHMD("hot_recommend_content")]];

        }];
        
        if (successHandler) {
            successHandler(titles,list);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


+ (void)RemoveAllTagSuccessHandler:(void (^)())successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/deleteTag") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler();
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

+ (void)CreatLeaderHotSuccessHandler:(void (^)(NSArray * _Nonnull, NSArray<NSDictionary *> * _Nonnull))successHandler {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/recommend") pamameters:@{@"type":@5} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];


        NSMutableArray *titles = @[].mutableCopy;
        [list enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            NSString *music_recommend_category  = [obj objectForKey:kHMD("music_recommend_category")];

            
            if ([music_recommend_category isEqualToString:kHMD("music")]) {

                [titles addObject:[obj objectForKey:kHMD("music_name")]];

            } else {
                [titles addObject:[obj objectForKey:kHMD("music_original_singer")]];

            }
        }];
        
        if (successHandler) {
            successHandler(titles,list);
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}



+ (void)qyFunc_PostsMoodConfigWithSuccessHandler:(void (^)(id responseObject))successHandler{
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/shortposts/moodConfig") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        if (successHandler) {
            successHandler(responseObject[@"d"]);

        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}


@end
