
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, YZEDiscoveryFunctionShowType) {
    
    YZEDiscoveryFunctionShowNomalType,
    
    YZEDiscoveryFunctionShowDetailType,
    
    YZEDiscoveryFunctionShowIconType,
    
    YZEDiscoveryFunctionShowIconSVGA,
    
};
NS_ASSUME_NONNULL_BEGIN

@interface YZEDiscoveryBaseFunctionModel : NSObject


@property (nonatomic, copy) NSString *technician_show_avatar;

@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) NSString *title;

@property (nonatomic, copy) NSString *subTitle;

@property (nonatomic, assign) YZEDiscoveryFunctionShowType type;

@property (nonatomic, copy) void (^qyParm_touchHandler)(void);

+ (instancetype)qyFunc_modelWithIcon:(NSString *)icon title:(NSString *)title qyParm_touchHandler:(void (^)(void))qyParm_touchHandler;

+ (instancetype)qyFunc_modelWithIcon:(NSString *)icon title:(NSString *)title qyParm_subTitle:(NSString *)qyParm_subTitle type:(YZEDiscoveryFunctionShowType)showType qyParm_touchHandler:(void (^)(void))qyParm_touchHandler;

@end

@class QYCLA_DiscoveryBaseHeaderView;
@protocol YZEDiscoveryBaseHeaderViewDataSource <NSObject>

- (NSArray <YZEDiscoveryBaseFunctionModel *>*)qyFunc_modelInheaderView:(QYCLA_DiscoveryBaseHeaderView *)qyParm_headerView;


@end

@interface QYCLA_DiscoveryBaseHeaderView : UIView

@property (nonatomic, weak) id<YZEDiscoveryBaseHeaderViewDataSource> dataSource;

@end

NS_ASSUME_NONNULL_END
