
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN


@interface NSMutableAttributedStringModel : NSObject

@property (nonatomic, strong) NSDictionary *qyParm_attributedDic;
@property (nonatomic, copy) NSString *qyParm_attributedString;

+ (instancetype)qyFunc_modelWithAttributedDic:(NSDictionary *)qyParm_attributedDic qyParm_attributedString:(NSString *)qyParm_attributedString;


@end

@interface NSMutableAttributedString (Global)





+ (NSMutableAttributedString *)qyFunc_setAttributesWithDictionry:(NSDictionary *)dictionary text:(NSString *)text;



+ (NSMutableAttributedString *)qyFunc_setAttributesWithDictionry:(NSDictionary *)dictionary text:(NSString *)text rangString:(NSString *)rangString;



+ (NSMutableAttributedString *)qyFunc_setAttributesWithAttributedArray:(NSArray <NSMutableAttributedStringModel *> *)attributedArray text:(NSString *)text;


@end



NS_ASSUME_NONNULL_END
