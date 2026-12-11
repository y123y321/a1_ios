
#import "QYCLA_QQTagView.h"
#import "QYCLA_CustomButton.h"
@implementation QYCLA_QQTagView

- (instancetype)init
{
    if (self = [super init]) {
        self.qyParm_tagFontSize = 12;
        self.qyParm_tagSpace = 10;
        self.qyParm_padding = UIEdgeInsetsMake(10, 0, 10, 10);
        self.qyParm_Style = QQTagStyleNone;
    }
    return self;
}
- (instancetype)initWith:(QQTagStyle)TagViewStyle
{
    self = [super init];
    self.qyParm_tagFontSize = 12;
    self.qyParm_tagSpace = 10;
    self.qyParm_Style = TagViewStyle;
    self.qyParm_padding = UIEdgeInsetsMake(10, 0, 10, 0);
    return self;
}
- (void)QYCLA_QQTagItem:(QYCLA_QQTagItem *)QYCLA_QQTagItem
{
    if([self.delegate respondsToSelector:@selector(QYCLA_QQTagView:QYCLA_QQTagItem:)]) {
        [self.delegate QYCLA_QQTagView:self QYCLA_QQTagItem:QYCLA_QQTagItem];
    }
    
    if (QYCLA_QQTagItem.qyParm_Style == QQTagStyleEditNone) {
        [QYCLA_QQTagItem removeFromSuperview];
    }
}
- (void)changeTagStatus:(QQTagStyle)TagStyle string:(NSString *)string
{
    for (QYCLA_QQTagItem *item in self.subviews) {
        if([self stringIsEquals:item.text to:string]) {
            [item changeItemType:TagStyle];
        }
    }
}
- (void)remove:(NSString *)text
{
    for (QYCLA_QQTagItem *item in self.subviews) {
        if([self stringIsEquals:item.text to:text]) {
            [item removeFromSuperview];
        }
    }
}
- (void)addTags:(NSArray *)qyParm_tags
{
    for (int i = 0; i< qyParm_tags.count; i++) {
        [self addLabel:qyParm_tags[i] tag:i];
    }
}
- (void)addLabel:(NSString *)text tag:(NSInteger)tag {
    
    CGRect frame = CGRectZero;
    if(self.subviews && self.subviews.count > 0) {
        frame = [self.subviews lastObject].frame;
    }
    
    QYCLA_QQTagItem *Item = [[QYCLA_QQTagItem alloc]init];
    if (self.qyParm_Style == QQTagStyleEditSlect) {
        UIView *rightVeiw = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 20, 20)];
        QYCLA_CustomButton *button = [QYCLA_CustomButton buttonWithType:UIButtonTypeCustom];
        button.frame = CGRectMake(4, 5, 11, 11);
        [button setBackgroundImage:[UIImage imageNamed:kHMD("icon_cancel-2")] forState:UIControlStateNormal];

        button.info = Item;
        [button addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
        [rightVeiw addSubview:button];
        Item.rightView = rightVeiw;
        Item.rightViewMode = UITextFieldViewModeAlways;
        Item.qyParm_padding = UIEdgeInsetsMake(5, 5, 5, 20);
        Item.qyParm_Style = QQTagStyleEditNone;
        Item.qyParm_EditShowColor = SelectColor;
        Item.textColor = kTitleColor222;
    }else{
        Item.qyParm_padding = UIEdgeInsetsMake(5, 5, 5, 5);
    }
    Item.text = text;
    Item.tag = tag;
    Item.qyParm_mydelagete = self;
    Item.frame = CGRectMake(frame.origin.x, frame.origin.y, Item.frame.size.width, 24);
    [Item sizeToFit];
    [self addSubview:Item];

}
- (void)buttonClick:(QYCLA_CustomButton *)btn
{
    [self QYCLA_QQTagItem:btn.info];
}
- (void)layoutSubviews {
    [UIView beginAnimations:nil context:nil];
    CGFloat paddingRight = self.qyParm_padding.right;
    CGFloat cellspace = 24;
    CGFloat y = self.qyParm_padding.top;
    CGFloat x = self.qyParm_padding.left;
    CGRect frame;
    for(UIView *tag in self.subviews) {
        tag.height = 24;
        frame = tag.frame;
        frame.origin.x = x;
        frame.origin.y = y;
        
        if(frame.origin.x + frame.size.width + paddingRight > self.frame.size.width) {
            frame.origin.x = self.qyParm_padding.left;
            frame.origin.y = frame.origin.y + frame.size.height + 19;
            y = frame.origin.y;
        }
        
        if(frame.origin.x + frame.size.width > self.frame.size.width - paddingRight) {
            frame.size.width = self.frame.size.width - paddingRight - frame.origin.x;
        }
        
        x = frame.origin.x + frame.size.width + cellspace;
        tag.frame = frame;
        
        [tag qyFunc_cornerAllCornersWithCornerRadius:12];
    }
    CGFloat containerHeight = frame.origin.y + frame.size.height + self.qyParm_padding.bottom;
    CGRect containerFrame = self.frame;
    containerFrame.size.height = containerHeight <= 0 ? 20 : containerHeight;
    self.frame = containerFrame;
    if([self.delegate respondsToSelector:@selector(QYCLA_QQTagView:sizeChange:)]) {
        [self.delegate QYCLA_QQTagView:self sizeChange:self.frame];
    }
    [UIView commitAnimations];
}
- (BOOL)stringIsEquals:(NSString *)string to:(NSString *)string2 {
    return [string isEqualToString:string2];
}@end
