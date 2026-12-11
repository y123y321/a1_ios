
#import "QYCLA_XZRoomHotChatVC.h"




@interface QYCLA_XZRoomHotChatVC ()

@end

@implementation QYCLA_XZRoomHotChatVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.qyParm_isRoom = true;
    [self.inputView.textView.qyParm_faceButton removeFromSuperview];
}

- (void)qyFunc_hideView {
    [self.inputView reset];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.inputView.frame = CGRectMake(0, self.view.height - TTextView_Height, kWidth, TTextView_Height);
    self.tableView.frame = CGRectMake(0, kScaleWidth(155), kWidth, self.inputView.mj_y -  kScaleWidth(155));
}

- (void)inputController:(QYCLA_HotChatInputController *)inputController didChangeHeight:(CGFloat)height {
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        kLog(@"---------%.f",height);
        
        CGRect inputFrame = ws.inputView.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y = self.view.height - height;
        
        ws.inputView.frame = inputFrame;
        
        
        ws.tableView.height = ws.inputView.top  + kScaleWidth(20);
        [self qyFunc_scrollToBottomWithAnimated:NO];

    } completion:nil];

}

@end
