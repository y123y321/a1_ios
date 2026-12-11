
#import "QYCLA_QQTagItem.h"

@implementation QYCLA_QQTagItem
- (instancetype)init
{
    if (self = [super init]) {
        self.textColor = kTitleColor999;;
        self.font = [UIFont systemFontOfSize:12];
        self.textAlignment = NSTextAlignmentCenter;
        self.delegate = self;
        self.tintColor = [UIColor clearColor];
        self.backgroundColor = ShowColor;
        
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [self textFieldDidBegi];
        }]];
        
        [self addGestureRecognizer:[[UILongPressGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            
        }]];
    }
    return self;
}

-(void)textFieldDidBegi;

{
    if (self.qyParm_Style == QQTagStyleNone) {
        self.backgroundColor = ShowColor;
        self.textColor = kTitleColor999;
        self.qyParm_Style = QQTagStyleSlect;
    }else if(self.qyParm_Style == QQTagStyleSlect){
        self.backgroundColor = SelectColor ;
        self.textColor = kTitleColor222;
        self.qyParm_Style = QQTagStyleNone;
    }else {
        
    }
    
    if ([self.qyParm_mydelagete respondsToSelector:@selector(QYCLA_QQTagItem:)]) {
        [self.qyParm_mydelagete QYCLA_QQTagItem:self];
    }
    
}
- (void)changeItemType:(QQTagStyle)tagType
{
    if (tagType == QQTagStyleNone) {
        self.textColor = kTitleColor999;
        _qyParm_Style = QQTagStyleSlect;
    }else if(tagType == QQTagStyleSlect){
        self.textColor = kTitleColor222;
        _qyParm_Style = QQTagStyleNone;
    }else {
        
    }
}
- (BOOL)textFieldShouldReturn:(UITextField *)textField

{
    [textField resignFirstResponder];
    
    return YES;
    
}
- (void)setQyParm_EditShowColor:(UIColor *)qyParm_EditShowColor
{
    self.backgroundColor = qyParm_EditShowColor;
}
- (CGRect)textRectForBounds:(CGRect)bounds {
    return CGRectMake(bounds.origin.x + self.qyParm_padding.left,
                      bounds.origin.y + self.qyParm_padding.top,
                      bounds.size.width - self.qyParm_padding.right - self.qyParm_padding.left,
                      bounds.size.height - self.qyParm_padding.bottom - self.qyParm_padding.bottom);
}
- (void)setQyParm_padding:(UIEdgeInsets)qyParm_padding
{
    _qyParm_padding = qyParm_padding;
    
}
- (CGRect)editingRectForBounds:(CGRect)bounds {
    return [self textRectForBounds:bounds];
}
@end

