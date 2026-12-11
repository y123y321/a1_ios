
#import <Foundation/Foundation.h>

extern NSString *const MGJRouterParameterURL;
extern NSString *const MGJRouterParameterCompletion;
extern NSString *const MGJRouterParameterUserInfo;




typedef void (^MGJRouterHandler)(NSDictionary *routerParameters);




typedef id (^MGJRouterObjectHandler)(NSDictionary *routerParameters);

@interface QYCLA_MGJRouter : NSObject




+ (void)registerURLPattern:(NSString *)URLPattern toHandler:(MGJRouterHandler)handler;




+ (void)registerURLPattern:(NSString *)URLPattern toObjectHandler:(MGJRouterObjectHandler)handler;




+ (void)deregisterURLPattern:(NSString *)URLPattern;




+ (void)openURL:(NSString *)URL;




+ (void)openURL:(NSString *)URL completion:(void (^)(id result))completion;




+ (void)openURL:(NSString *)URL withUserInfo:(NSDictionary *)userInfo completion:(void (^)(id result))completion;




+ (id)objectForURL:(NSString *)URL;




+ (id)objectForURL:(NSString *)URL withUserInfo:(NSDictionary *)userInfo;




+ (BOOL)canOpenURL:(NSString *)URL;
+ (BOOL)canOpenURL:(NSString *)URL matchExactly:(BOOL)exactly;




+ (NSString *)generateURLWithPattern:(NSString *)pattern parameters:(NSArray *)parameters;
@end
