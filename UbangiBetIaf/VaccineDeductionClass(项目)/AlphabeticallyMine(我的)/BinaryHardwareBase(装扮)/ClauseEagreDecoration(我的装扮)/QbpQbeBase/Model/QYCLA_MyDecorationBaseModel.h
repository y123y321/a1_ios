



typedef NS_ENUM(NSInteger, YZEMyDecorationBaseType) {
    
    YZEMyDecorationBaseAvatar,
    
    YZEMyDecorationBaseMounts,
    
    YZEMyDecorationBaseBubble,
    
    YZEMyDecorationBaseEntrance,

    YZEMyDecorationBaseSound,
    
    YZEMyDecorationBaseUserPorfile,
    
    YZEMyDecorationBaseTitle
};

#import "QYCLA_DecorationBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyDecorationBaseModel : QYCLA_DecorationBaseModel
@property (nonatomic, copy) NSString *ornament_expire_time;
@property (nonatomic, copy) NSString *defaultImage;
@property (nonatomic, copy) NSString *show_time;
@property (nonatomic, copy) NSString *typeTitle;
@property (nonatomic, assign) YZEMyDecorationBaseType type;
@property (nonatomic, copy) void (^clickHandler)(void);
@end

NS_ASSUME_NONNULL_END
