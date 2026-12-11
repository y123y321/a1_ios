
#import "UILabel+NewTT_GHome.h"
#import <objc/runtime.h>

@implementation UILabel (GHome)
- (NSTextAttachment *)qyParm_attach {
    return objc_getAssociatedObject(self, _cmd);
}
- (void)setQyParm_attach:(NSTextAttachment *)qyParm_attach {
    objc_setAssociatedObject(self, @selector(qyParm_attach), qyParm_attach, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
- (CGFloat)adaptWithText: (NSString *)text
                    font: (UIFont *)font
                maxWidth: (CGFloat)maxWidth   {
    self.text = text;
    self.font = font;
    CGSize size = [text boundingRectWithSize:CGSizeMake(maxWidth, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName : font} context:nil].size;
    return size.height;
}

- (void)adaptWithText: (NSString *)text
                frame: (CGRect)frame
                 font: (UIFont *)font {
    self.text = text;
    self.font = font;
    self.numberOfLines = 0;
    CGSize size = [text boundingRectWithSize:CGSizeMake(MAXFLOAT, frame.size.height) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName : font} context:nil].size;
    self.frame = CGRectMake(frame.origin.x, frame.origin.y, size.width, size.height);
    self.width = size.width;
}

- (void)creatRichTextWithText: (NSString *)text
                        frame: (CGRect)frame
                         font: (UIFont *)font
                    imageName: (NSString *)imageName
                     maxWidth: (CGFloat)maxWidth  {

    if (text.length == 0) {
        return;
    }
    text = [NSString stringWithFormat:@"%@ ",text];
    NSMutableAttributedString *attString = [[NSMutableAttributedString alloc]initWithString:text];

    [attString addAttribute:NSFontAttributeName value:font range:NSMakeRange(0, text.length)];
    UIImage *image = [UIImage imageNamed:imageName];
  
    self.numberOfLines = 0;
    CGSize size = [text boundingRectWithSize:CGSizeMake(MAXFLOAT, frame.size.height) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName : font} context:nil].size;

    NSTextAttachment *qyParm_attach = [[NSTextAttachment alloc]init];
    qyParm_attach.image = image;
    qyParm_attach.bounds = CGRectMake(0, 3, 10, 6);
    NSAttributedString *str = [NSAttributedString attributedStringWithAttachment:qyParm_attach];
    self.qyParm_attach = qyParm_attach;
    
    [attString insertAttributedString:str atIndex:attString.length];
    
    self.attributedText = attString;
    self.lineBreakMode = NSLineBreakByTruncatingMiddle;
    
    CGFloat labelWidth = (ceil(size.width) + 10) > maxWidth ? maxWidth - 10 :ceil(size.width) + 10;
    if (labelWidth > maxWidth) {
        labelWidth = labelWidth - 10;
    }
    self.frame = CGRectMake((maxWidth -labelWidth) * 0.5, 0, labelWidth , frame.size.height);
}

@end
