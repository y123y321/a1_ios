
#import "XJTypeWriterLabel.h"

@interface XJTypeWriterLabel ()
@property (nonatomic,strong) NSTimer *countDownTimer;                      
@end
@implementation XJTypeWriterLabel
- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.hasSound = YES;
        self.typewriteTimeInterval = 0.3;
    }
    return self;
}

-(void)startTypewrite
{

    if (_countDownTimer) {
        [_countDownTimer invalidate];
        _countDownTimer = nil;
        self.currentIndex = 0;
    }
    _countDownTimer = [NSTimer scheduledTimerWithTimeInterval:self.typewriteTimeInterval target:self selector:@selector(outPutWord:) userInfo:nil repeats:YES];
    [[NSRunLoop currentRunLoop] addTimer:_countDownTimer forMode:NSRunLoopCommonModes];

}

-(void)outPutWord:(id)atimer
{
    if (self.text.length <= self.currentIndex) {
        [atimer invalidate];
        atimer = nil;
        
        self.typewriteEffectBlock();
    }else{
        self.currentIndex++;
        NSDictionary *dic = @{NSForegroundColorAttributeName: self.typewriteEffectColor};
        NSMutableAttributedString *mutStr = [[NSMutableAttributedString alloc] initWithString:self.text];
        [mutStr addAttributes:dic range:NSMakeRange(0, self.currentIndex)];

        [UIView transitionWithView:self duration:0.5 options:(UIViewAnimationOptionTransitionCrossDissolve) animations:^{
            [self setAttributedText:mutStr];
        } completion:^(BOOL finished) {
        }];
        
        self.hasSound? AudioServicesPlaySystemSound (soundID):AudioServicesPlaySystemSound (0);
    }
}

- (void)dealloc{
    [_countDownTimer invalidate];
    _countDownTimer = nil;
}

@end
