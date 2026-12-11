



typedef NS_ENUM(NSInteger, YZEIntegralDecorationSectionType) {
    YZEIntegralDecorationSectionAvatar,
    YZEIntegralDecorationSectionBubble,
    YZEIntegralDecorationSectionMount
    
};

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_DecorationBaseModel;
@interface QYCLA_IntegralDecorationSectionModel : NSObject
@property (nonatomic, strong) NSArray <QYCLA_DecorationBaseModel *>*listModel;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, assign) YZEIntegralDecorationSectionType type;

+ (instancetype)qyFunc_modelWithArray:(NSArray <QYCLA_DecorationBaseModel *> *)listModel title:(NSString *)title type:(YZEIntegralDecorationSectionType)type;
@end

NS_ASSUME_NONNULL_END
