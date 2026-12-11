

#import "QYCLA_ExpandLabel.h"


#define PackUpStr  @" 收起 "
#define ExpandStr  @"... 展开全部"
#define FONT(s)               [UIFont systemFontOfSize:(s)]
#define FONT_BOLD(s)          [UIFont boldSystemFontOfSize:(s)]

#define RATIO(size)      (size)/2.0


@interface QYCLA_ExpandLabel ()



@property (nonatomic, assign) CGFloat qyParm_yyLabelW;



@property (nonatomic, readonly) NSAttributedString * qyParm_textAtt;




@property (nonatomic, assign,readonly) CGFloat maxHeight;



@property (nonatomic, assign,readonly) CGFloat qyParm_trueHeight;




@property (nonatomic, copy) NSMutableAttributedString * qyParm_tmpTextAtt;
@end
@implementation QYCLA_ExpandLabel


- (void)setExpandAtt:(NSString *)text YYLabelW:(CGFloat)YYLabelW MaxLineNum:(NSInteger)maxLineNum font:(UIFont*)font color:(UIColor *)color LineSpace:(CGFloat)qyParm_lineSpace{
    
    self.numberOfLines = 0;
    
    NSMutableAttributedString *att = [[NSMutableAttributedString alloc] initWithString:text];
    
    if (qyParm_lineSpace) {
        NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc]init];

        [paragraphStyle setLineSpacing:qyParm_lineSpace];

        [att addAttribute:NSParagraphStyleAttributeName

                              value:paragraphStyle

                              range:NSMakeRange(0, [text length])];
    }
    
    if (font) {
        att.yy_font = font;
    }
    
    if (color) {
        att.yy_color = color;
    }
    
    
    _qyParm_textAtt =  att;
    
    _qyParm_yyLabelW = YYLabelW;
    
    _qyParm_tmpTextAtt = [_qyParm_textAtt mutableCopy];
    
    [_qyParm_tmpTextAtt appendAttributedString:[self appendAttriStringWithFont:font]];
    
    
    _maxHeight = [self getMaxNumHeight:maxLineNum];
    
    
    _qyParm_trueHeight = [self getMaxNumHeight:0];
    
    kLog(@"高度====%f=====%f",_maxHeight,_qyParm_trueHeight);
    
    self.attributedText = _qyParm_textAtt;
    
    [self updateExpand];
}

- (void)updateExpand{
    if (_qyParm_isExpand) {
        [self expandString];
        if (self.block) {
            self.block(_qyParm_trueHeight);
        }
    }else{
        [self packUpString];
        
        self.truncationToken = [self getShowMoreAtt];
        
        if (self.block) {
            self.block(_maxHeight);
        }
    }
    
}

- (CGFloat)getMaxNumHeight:(NSInteger)maxNum{
       
   

   YYTextContainer *qyParm_container = [YYTextContainer new];
   qyParm_container.size = CGSizeMake(_qyParm_yyLabelW, CGFLOAT_MAX);
   qyParm_container.maximumNumberOfRows = maxNum;
   
    
    
    YYTextLayout * textLayout = [YYTextLayout layoutWithContainer:qyParm_container text:maxNum== 0?self.qyParm_tmpTextAtt:self.qyParm_textAtt];
   
   
    return textLayout.textBoundingSize.height + RATIO(10);
}

- (NSAttributedString *)appendAttriStringWithFont:(UIFont *)font {
    if (!font) {
        font = [UIFont systemFontOfSize:RATIO(24)];
    }
    
    NSString *appendText = PackUpStr;
    NSMutableAttributedString *append = [[NSMutableAttributedString alloc] initWithString:appendText attributes:@{NSFontAttributeName : font, NSForegroundColorAttributeName : kTitleColor999}];
    
    YYTextHighlight *hi = [YYTextHighlight new];
    [append yy_setTextHighlight:hi range:[append.string rangeOfString:appendText]];

    __weak typeof(self) weakSelf = self;
    hi.tapAction = ^(UIView *containerView, NSAttributedString *text, NSRange range, CGRect rect) {
        [weakSelf reloadNewFrame:NO];
        
    };
    
    return append;
}

- (void)expandString {
    NSMutableAttributedString *attri = [_qyParm_textAtt mutableCopy];
    [attri appendAttributedString:[self appendAttriStringWithFont:attri.yy_font]];
    self.attributedText = attri;
}

- (void)packUpString {
    NSString *appendText = PackUpStr;
    NSMutableAttributedString *attri = [self.attributedText mutableCopy];
    NSRange range = [attri.string rangeOfString:appendText options:NSBackwardsSearch];

    if (range.location != NSNotFound) {
        [attri deleteCharactersInRange:range];
    }

    self.attributedText = attri;
}

- (NSAttributedString *)getShowMoreAtt{
    UIFont *font16 = _qyParm_textAtt.yy_font;

    
    NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:ExpandStr];
    
    
    [text addAttribute:NSForegroundColorAttributeName value:kTitleColor999 range:NSMakeRange(3, text.length-3)];
    

    YYTextHighlight *hi = [YYTextHighlight new];
    [text yy_setTextHighlight:hi range:[text.string rangeOfString:ExpandStr]];
    
    __weak typeof(self) weakSelf = self;
    hi.tapAction = ^(UIView *containerView, NSAttributedString *text, NSRange range, CGRect rect) {
        [weakSelf reloadNewFrame:YES];
    };
    
    text.yy_font = font16;
    
    YYLabel *seeMore = [YYLabel new];
    seeMore.attributedText = text;
    [seeMore sizeToFit];
    NSAttributedString *truncationToken = [NSAttributedString yy_attachmentStringWithContent:seeMore contentMode:UIViewContentModeCenter attachmentSize:seeMore.frame.size alignToFont:text.yy_font alignment:YYTextVerticalAlignmentTop];
    
    return truncationToken;
}

- (void)reloadNewFrame:(BOOL)qyParm_isExpand{
    _qyParm_isExpand = qyParm_isExpand;
    
    
    self.qyParm_clickBlock();

}
@end
