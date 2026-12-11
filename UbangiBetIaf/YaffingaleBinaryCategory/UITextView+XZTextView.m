
#import "UITextView+XZTextView.h"
#import "WHC_AutoLayout.h"

@interface UITextView ()
@property (nonatomic,strong) UILabel *qyParm_placeholderLabel;
@property (nonatomic,strong) UILabel *qyParm_wordCountLabel;
@end
@implementation UITextView (XZTextView)

static NSString *PLACEHOLDLABEL = @"placelabel";
static NSString *PLACEHOLD = @"placehold";
static NSString *WORDCOUNTLABEL = @"wordcount";
static const void *limitLengthKey = &limitLengthKey;



-(void)setQyParm_placeholderLabel:(UILabel *)qyParm_placeholderLabel {
    objc_setAssociatedObject(self, &PLACEHOLDLABEL, qyParm_placeholderLabel, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (UILabel *)qyParm_placeholderLabel {
    return objc_getAssociatedObject(self, &PLACEHOLDLABEL);
}

- (void)setWordCountLabel:(UILabel *)wordCountLabel {
    objc_setAssociatedObject(self, &WORDCOUNTLABEL, wordCountLabel, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (UILabel *)wordCountLabel {
    return objc_getAssociatedObject(self, &WORDCOUNTLABEL);
}

- (void)setPlaceholder:(NSString *)placeholder {
    objc_setAssociatedObject(self, &PLACEHOLD, placeholder, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [self setPlaceHolderLabel:placeholder];
}

- (NSString *)placeholder {
    return objc_getAssociatedObject(self, &PLACEHOLD);
}

- (NSNumber *)qyParm_limitLength {
    return objc_getAssociatedObject(self, limitLengthKey);
}

- (void)setQyParm_limitLength:(NSNumber *)qyParm_limitLength {
    objc_setAssociatedObject(self, limitLengthKey, qyParm_limitLength, OBJC_ASSOCIATION_COPY_NONATOMIC);

    [self addLimitLengthObserver:[qyParm_limitLength intValue]];
    [self setWordcountLable:qyParm_limitLength];
}

- (void)setPlaceHolderLabel:(NSString *)placeholder {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textFieldChanged:) name:UITextViewTextDidChangeNotification object:self];
    

     
    self.qyParm_placeholderLabel = [[UILabel alloc] init];
    self.qyParm_placeholderLabel.font = self.font?self.font:[UIFont systemFontOfSize:13.];
    self.qyParm_placeholderLabel.text = placeholder;
    self.qyParm_placeholderLabel.numberOfLines = 0;
    self.qyParm_placeholderLabel.lineBreakMode = NSLineBreakByWordWrapping;
    
    if ([placeholder isEqualToString:@"请输入技能介绍"]) {
        self.qyParm_placeholderLabel.textAlignment = NSTextAlignmentLeft;
    } else {
        self.qyParm_placeholderLabel.textAlignment = NSTextAlignmentRight;
    }
    
    self.qyParm_placeholderLabel.textColor = [UIColor lightGrayColor];
    CGRect rect = [placeholder boundingRectWithSize:CGSizeMake(CGRectGetWidth(self.frame)-7, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName: self.font?self.font:[UIFont systemFontOfSize:13.]} context:nil];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        self.qyParm_placeholderLabel.frame = CGRectMake(4, 7, self.width-8, rect.size.height);
    });
    
    [self addSubview:self.qyParm_placeholderLabel];
    self.qyParm_placeholderLabel.hidden = self.text.length > 0 ? YES : NO;
}

- (void)setPlaceholderFont:(UIFont *)placeholderFont{
    self.qyParm_placeholderLabel.font = placeholderFont;
}

- (void)setQyParm_placeholderAlignment:(NSTextAlignment)qyParm_placeholderAlignment{
    self.qyParm_placeholderLabel.textAlignment = qyParm_placeholderAlignment;
    CGRect rect = [self.qyParm_placeholderLabel.text boundingRectWithSize:CGSizeMake(CGRectGetWidth(self.frame)-7, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName: self.font?self.font:[UIFont systemFontOfSize:13.]} context:nil];
}

- (void)setWordcountLable:(NSNumber *)qyParm_limitLength {
    self.wordCountLabel = [[UILabel alloc] init];
    self.wordCountLabel.textAlignment = UITextAlignmentRight;
    self.wordCountLabel.textColor = [UIColor lightGrayColor];
    self.wordCountLabel.font = self.font?self.font:[UIFont systemFontOfSize:13.];
    if (self.text.length > [qyParm_limitLength integerValue]) {
        self.text = [self.text substringToIndex:[self.qyParm_limitLength intValue]];
    }
    self.wordCountLabel.text = [NSString stringWithFormat:@"(%lu/%@)",(unsigned long)self.text.length,qyParm_limitLength];
    [self addSubview:self.wordCountLabel];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.wordCountLabel.frame = CGRectMake(0, CGRectGetHeight(self.frame) - 25, self.width - 5, 20);
    });
}

- (void)addLimitLengthObserver:(int)length {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(limitLengthEvent) name:UITextViewTextDidChangeNotification object:self];
}

- (void)limitLengthEvent {

    if ([self.text length] > [self.qyParm_limitLength intValue]) {

        self.text = [self.text substringToIndex:[self.qyParm_limitLength intValue]];
    }
}

- (void)setDataText:(NSString *)dataText{
    self.text = dataText;
    self.qyParm_placeholderLabel.hidden = self.text.length != 0;
    [self textFieldChanged:nil];
}

- (void)textFieldChanged:(NSNotification *)notification {
    if (self.placeholder) {
        self.qyParm_placeholderLabel.hidden = YES;
        
        if (self.text.length == 0) {
            
            self.qyParm_placeholderLabel.hidden = NO;
        }
    }
    if (self.qyParm_limitLength) {
        
        NSInteger wordCount = self.text.length;
        if (wordCount > [self.qyParm_limitLength integerValue]) {
            wordCount = [self.qyParm_limitLength integerValue];
        }
        self.wordCountLabel.text = [NSString stringWithFormat:@"%ld/%@",wordCount,self.qyParm_limitLength];
    }
}

@end
