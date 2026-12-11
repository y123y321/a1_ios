typedef NS_ENUM(NSUInteger, InputStatus) {
    Input_Status_Input_Photo,
    Input_Status_Input_Face,
    Input_Status_Input_Other,
};

#import "QYCLA_HNPublishFuntionView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_XZTagsListView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_HNPublishFuntionView ()<YZEFaceViewDelegate, YZEMenuViewDelegate>
@property (nonatomic, assign) InputStatus status;
@end

@implementation QYCLA_HNPublishFuntionView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self ttz_createView];
    }
    return self;
}

- (void)ttz_createView {
    
    UIView *qyParm_contenView = [[UIView alloc] init];
    [self addSubview:qyParm_contenView];
    [qyParm_contenView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    NSArray *ar1 = @[@(HNPublishFuntionMood),@(HNPublishFuntionPhoto),@(HNPublishFuntionVideo)];
    NSArray *ar2 = @[@" 心情",@" 图片",@" 视频"];
    NSArray *ar3 = @[kHMD("zone_xq"),kHMD("zone_tp"),kHMD("zone_sp")];


    
    CGFloat left = 0;
    for (int i = 0; i<ar1.count; i++) {
        UIButton *button = [UIButton newBtnByPram:kTitleColor666 font:kGlobelRegularFont(14) title:ar2[i]];
        button.tag = [ar1[i] intValue];
        [button setImage:kIMAGEMake(ar3[i]) forState:UIControlStateNormal];
        [button addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_contenView addSubview:button];
        button.whc_LeftSpace(left).whc_TopSpace(0).whc_BottomSpace(0);
        left += kScaleWidth(24+64);
    }
    
    
    
    
    _status = Input_Status_Input_Other;
}


- (void)hideFaceAnimation
{
    self.qyParm_faceView.hidden = NO;
    self.qyParm_faceView.alpha = 1.0;
    self.qyParm_menuView.hidden = NO;
    self.qyParm_menuView.alpha = 1.0;
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        ws.qyParm_faceView.alpha = 0.0;
        ws.qyParm_menuView.alpha = 0.0;
    } completion:^(BOOL finished) {
        ws.qyParm_faceView.hidden = YES;
        ws.qyParm_faceView.alpha = 1.0;
        ws.qyParm_menuView.hidden = YES;
        ws.qyParm_menuView.alpha = 1.0;
        [ws.qyParm_menuView removeFromSuperview];
        [ws.qyParm_faceView removeFromSuperview];
    }];
}

- (void)showFaceAnimation
{
    [self addSubview:self.qyParm_faceView];
    [self addSubview:self.qyParm_menuView];
    
    self.qyParm_faceView.hidden = NO;
    CGRect frame = self.qyParm_faceView.frame;
    frame.origin.y = kHeight;
    self.qyParm_faceView.frame = frame;
    
    self.qyParm_menuView.hidden = NO;
    frame = self.qyParm_menuView.frame;
    frame.origin.y = self.qyParm_faceView.frame.origin.y + self.qyParm_faceView.frame.size.height;
    self.qyParm_menuView.frame = frame;
    
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        CGRect newFrame = ws.qyParm_faceView.frame;
        newFrame.origin.y = FUNCTIONVIEW_HEIGHT;
        ws.qyParm_faceView.frame = newFrame;
        
        newFrame = ws.qyParm_menuView.frame;
        newFrame.origin.y = ws.qyParm_faceView.frame.origin.y + ws.qyParm_faceView.frame.size.height;
        ws.qyParm_menuView.frame = newFrame;
    } completion:nil];
}

- (void)qyFunc_hideFace {
    
    if (_status == Input_Status_Input_Other) {
        return;
    }
    _status = Input_Status_Input_Other;
    
    [self hideFaceAnimation];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didChangeHeight:)]) {
        [self.delegate qyFunc_functionView:self didChangeHeight:FUNCTIONVIEW_HEIGHT + kSafeAreaBottomHeight];
    }
}


- (void)buttonClick:(UIButton *)sender {
    
    
    if (sender.tag == HNPublishFuntionEmoji) {
        if([[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups.count == 0){
            return;
        }
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didClickButtonWithType:)]) {
            [self.delegate qyFunc_functionView:self didClickButtonWithType:sender.tag];
        }
        
        [self showFaceAnimation];
        
        _status = Input_Status_Input_Face;
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didChangeHeight:)]) {
            [self.delegate qyFunc_functionView:self didChangeHeight:FUNCTIONVIEW_HEIGHT + self.qyParm_faceView.frame.size.height + self.qyParm_menuView.frame.size.height + kSafeAreaBottomHeight];
        }
        
    } else {
        
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didClickButtonWithType:)]) {
            [self.delegate qyFunc_functionView:self didClickButtonWithType:sender.tag];
        }
        
        return;;
        
        if (_status == Input_Status_Input_Photo) {
            return;
        }
        
        _status = Input_Status_Input_Photo;
        
        [self hideFaceAnimation];
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didChangeHeight:)]) {
            [self.delegate qyFunc_functionView:self didChangeHeight:FUNCTIONVIEW_HEIGHT + kSafeAreaBottomHeight];
        }
        
    }
    
    
}




- (void)qyParm_menuView:(QYCLA_MenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index
{
    [self.qyParm_faceView scrollToFaceGroupIndex:index];
}

- (void)qyFunc_menuViewDidSendMessage:(QYCLA_MenuView *)qyParm_menuView
{


}

- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView scrollToFaceGroupIndex:(NSInteger)index
{
    [self.qyParm_menuView scrollToMenuIndex:index];
}

- (void)qyFunc_faceViewDidBackDelete:(QYCLA_FaceView *)qyParm_faceView
{
}

- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEFaceGroup *group = [[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups[indexPath.section];
    YZEFaceCellData *qyParm_face = group.qyParm_faces[indexPath.row];
    if(indexPath.section == 0){
        
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_functionView:didSelectFace:)]) {
            [self.delegate qyFunc_functionView:self didSelectFace:qyParm_face.name];
        }
        
    }

}


- (QYCLA_FaceView *)qyParm_faceView {
    if(!_qyParm_faceView){
        _qyParm_faceView = [[QYCLA_FaceView alloc] initWithFrame:CGRectMake(0, FUNCTIONVIEW_HEIGHT, self.frame.size.width, TFaceView_Height)];
        _qyParm_faceView.delegate = self;
        [_qyParm_faceView setData:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups];
    }
    return _qyParm_faceView;
}


- (QYCLA_MenuView *)qyParm_menuView {
    if(!_qyParm_menuView){
        _qyParm_menuView = [[QYCLA_MenuView alloc] initWithFrame:CGRectMake(0, self.qyParm_faceView.frame.origin.y + self.qyParm_faceView.frame.size.height, self.frame.size.width, TMenuView_Menu_Height)];
        _qyParm_menuView.delegate = self;
        
        QYCLA_YZEUIKitConfig *config = [[QYCLA_YZEUIKit sharedInstance] getConfig];
        NSMutableArray *menus = [NSMutableArray array];
        for (NSInteger i = 0; i < config.qyParm_faceGroups.count; ++i) {
            YZEFaceGroup *group = config.qyParm_faceGroups[i];
            YZEMenuCellData *data = [[YZEMenuCellData alloc] init];
            data.path = group.qyParm_menuPath;
            data.isSelected = NO;
            if(i == 0){
                data.isSelected = YES;
            }
            [menus addObject:data];
        }
        [_qyParm_menuView setData:menus];
    }
    return _qyParm_menuView;
}


@end
