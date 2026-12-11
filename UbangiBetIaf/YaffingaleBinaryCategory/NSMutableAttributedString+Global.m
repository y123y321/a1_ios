
#import "NSMutableAttributedString+Global.h"

@implementation NSMutableAttributedStringModel


+ (instancetype)qyFunc_modelWithAttributedDic:(NSDictionary *)qyParm_attributedDic qyParm_attributedString:(NSString *)qyParm_attributedString {
    
    return [[NSMutableAttributedStringModel alloc] initWithAttributedDic:qyParm_attributedDic qyParm_attributedString:qyParm_attributedString];
    
}

- (instancetype)initWithAttributedDic:(NSDictionary *)qyParm_attributedDic qyParm_attributedString:(NSString *)qyParm_attributedString {
    
    if (self = [super init]) {
        self.qyParm_attributedDic = qyParm_attributedDic;
        self.qyParm_attributedString = qyParm_attributedString;
    }
    return self;
}

@end

@implementation NSMutableAttributedString (Global)

+ (NSMutableAttributedString *)qyFunc_setAttributesWithDictionry:(NSDictionary *)dictionary text:(NSString *)text {
    
    return [self qyFunc_setAttributesWithDictionry:dictionary text:text rangString:text];
    
}

+ (NSMutableAttributedString *)qyFunc_setAttributesWithDictionry:(NSDictionary *)dictionary text:(NSString *)text rangString:(NSString *)rangString{
    
    if (text.length <= 0) {
        return nil;
    }
    
    if (rangString.length <= 0) {
        return nil;
    }
    
    NSMutableAttributedString *rateLabelAttr = [[NSMutableAttributedString alloc] initWithString:text];
    
    [rateLabelAttr setAttributes:dictionary range:[text rangeOfString:rangString]];
    return rateLabelAttr;
    
}

+ (NSMutableAttributedString *)qyFunc_setAttributesWithAttributedArray:(NSArray <NSMutableAttributedStringModel *> *)attributedArray text:(NSString *)text{
    
    if (text.length <= 0) {
        return nil;
    }
    
    NSMutableAttributedString *rateLabelAttr = [[NSMutableAttributedString alloc] initWithString:text];
    
    if (attributedArray.count <= 0) return rateLabelAttr;
    
    
    [rateLabelAttr beginEditing];
    
    for (NSMutableAttributedStringModel *attributedModel in attributedArray) {
        
        if (attributedModel.qyParm_attributedString.length > 0) {
            [rateLabelAttr addAttribute:[attributedModel.qyParm_attributedDic.allKeys firstObject] value:[attributedModel.qyParm_attributedDic.allValues firstObject] range:[text rangeOfString:attributedModel.qyParm_attributedString]];
        }
    }
    [rateLabelAttr endEditing];
    
    
    return rateLabelAttr;
    
}




@end
