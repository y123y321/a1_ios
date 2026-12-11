//
//  QYCLA_OneClickGiveView.m
//  QYPUCT
//
//  Created by mac on 2023/9/18.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_OneClickGiveView.h"

@interface QYCLA_OneClickGiveView ()<YZEOneClickGiftPackViewDelegate>

@property (nonatomic, weak) UIButton *sendBtn;

@end

@implementation QYCLA_OneClickGiveView

- (QYCLA_OneClickGiftPackView *)qyParm_packView {
    
    if (!_qyParm_packView) {
        _qyParm_packView = [[QYCLA_OneClickGiftPackView alloc] init];
        _qyParm_packView.delegate = self;
        _qyParm_packView.backgroundColor = kRGBColor(0x05001A, 1);
    }
    return _qyParm_packView;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = kRGBColor(0x05001A, 1);
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
 
    UIButton *backBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    backBtn.frame = CGRectMake(16, 0, kScaleWidth(44), kScaleWidth(39));
    [backBtn setImage:[UIImage imageNamed:@"back_white"] forState:UIControlStateNormal];
    [backBtn addTarget:self action:@selector(back) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:backBtn];
    
    
    UIButton *qyParm_packButton = [[UIButton alloc] init];
    qyParm_packButton.frame = CGRectMake((self.width - kScaleWidth(100))/2, 0, kScaleWidth(100), kScaleWidth(39));
    [qyParm_packButton setTitle:@"一键送礼" forState:UIControlStateNormal];
    [qyParm_packButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("lw_bbBg")] forState:(UIControlStateNormal)];

    [qyParm_packButton setTitleColor:kWhiteColor forState:UIControlStateNormal];
    qyParm_packButton.titleLabel.font = kGlobelRegularFont(14);
    [self addSubview:qyParm_packButton];
    
    
    QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView = [[QYCLA_BaseGiftRecieveUserView alloc] init];
    qyParm_recieveUserView.qyParm_lineLayer.hidden = YES;
    [self addSubview:qyParm_recieveUserView];
    qyParm_recieveUserView.backgroundColor = kRGBColor(0x05001A, 1);
    self.qyParm_recieveUserView = qyParm_recieveUserView;
    
    CGFloat recieveUserViewX = 0;
    CGFloat recieveUserViewY = kScaleWidth(39);
    CGFloat recieveUserViewW = self.width - recieveUserViewX * 2;
    CGFloat recieveUserViewH = RECIEVE_USER_VIEW_HEIGHT;
    self.qyParm_recieveUserView.frame = CGRectMake(recieveUserViewX, recieveUserViewY, recieveUserViewW, recieveUserViewH);
    
    
    self.qyParm_packView.frame = CGRectMake(0, recieveUserViewY + recieveUserViewH, self.width, kScaleWidth(213));
    [self addSubview:self.qyParm_packView];
    
    [self.qyParm_packView qyFunc_setGiftPackViewStatus:NO];
    
    CGFloat functionViewH = kScaleWidth(40);
    CGFloat functionViewX = kScaleWidth(42);
    CGFloat functionViewY = self.height - functionViewH - kSafeAreaBottomHeight + kScaleWidth(10);
    CGFloat functionViewW = (self.width - functionViewX * 2 - kScaleWidth(30))/2;
    
    UIButton *allSelectedBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    allSelectedBtn.frame = CGRectMake(functionViewX, functionViewY, functionViewW, functionViewH);
    [allSelectedBtn setBackgroundImage:[UIImage imageWithColor:kColor(0xfcfcfb)] forState:UIControlStateNormal];
    [allSelectedBtn setBackgroundImage:[UIImage  backGradualImageBySize:CGSizeMake(functionViewW, functionViewH)] forState:UIControlStateSelected];
    [allSelectedBtn setTitle:@"全选" forState:UIControlStateNormal];
    [allSelectedBtn setTitle:@"取消全选" forState:UIControlStateSelected];
    [allSelectedBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [allSelectedBtn setTitleColor:kWhiteColor forState:UIControlStateSelected];
    allSelectedBtn.titleLabel.font = kGlobelRegularFont(12);
    [allSelectedBtn addTarget:self action:@selector(selectedAll:) forControlEvents:UIControlEventTouchUpInside];
    
    allSelectedBtn.layer.masksToBounds = YES;
    allSelectedBtn.layer.cornerRadius = kScaleWidth(20);
    [self addSubview:allSelectedBtn];
    self.allSelectedBtn = allSelectedBtn;
    
    UIButton *sendBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    sendBtn.frame = CGRectMake(functionViewX + kScaleWidth(30) + functionViewW, functionViewY, functionViewW, functionViewH);
    [sendBtn setBackgroundImage:[UIImage imageWithColor:kColor(0xfcfcfb)] forState:UIControlStateDisabled];
    [sendBtn setBackgroundImage:[UIImage  backGradualImageBySize:CGSizeMake(functionViewW, functionViewH)] forState:UIControlStateNormal];
    [sendBtn setTitle:@"送礼" forState:UIControlStateNormal];
    [sendBtn setTitleColor:kTitleColor999 forState:UIControlStateDisabled];
    [sendBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
    sendBtn.titleLabel.font = kGlobelRegularFont(12);
    [sendBtn addTarget:self action:@selector(sendClick) forControlEvents:UIControlEventTouchUpInside];
    sendBtn.layer.masksToBounds = YES;
    sendBtn.layer.cornerRadius = kScaleWidth(20);
    [self addSubview:sendBtn];
    self.sendBtn = sendBtn;
    
    self.sendBtn.enabled = NO;
}

- (void)back{
    
    [UIView animateWithDuration:0.3 animations:^{
        self.frame = CGRectMake(0, self.height, self.width, self.height);
    } completion:^(BOOL finished) {
        self.hidden = YES;
    }];
}

- (void)selectedAll:(UIButton *)sender{
    sender.selected = !sender.selected;
    
    if(sender.selected){
        [self.qyParm_packView selectedAll:YES];
    }else{
        [self.qyParm_packView selectedAll:NO];
    }
    
    [self checkButtonStatus];
}

- (void)sendClick{
    self.sendBtn.enabled = NO;
    if (self.qyParm_sendHandler) {
        NSMutableArray *sendArr = [NSMutableArray array];
        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in self.qyParm_packView.qyParm_faceGroups) {
            if(qyParm_detailModel.isSelect){
                [sendArr addObject:qyParm_detailModel];
            }
        }
        
        self.qyParm_sendHandler(sendArr);
    }
}

- (void)checkButtonStatus{
    for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in _qyParm_packView.qyParm_faceGroups) {

        if(qyParm_detailModel.isSelect){
            self.sendBtn.enabled = YES;
            return;
        }
    }
    
    self.sendBtn.enabled = NO;
}

- (void)qyFunc_packViewGiftDataRefresh{
    [self checkButtonStatus];
}

- (void)qyFunc_packViewDidSelectItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    [self checkButtonStatus];
    
    QYCLA_BaseGiftDetailModel *detailModel = _qyParm_packView.qyParm_faceGroups[indexPath.row];
    
    if(detailModel.isSelect){//选中
        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in _qyParm_packView.qyParm_faceGroups) {

            if(!qyParm_detailModel.isSelect){
                return;
            }
        }
        self.allSelectedBtn.selected = YES;
    }else{//取消
        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in _qyParm_packView.qyParm_faceGroups) {

            if(qyParm_detailModel.isSelect){
                return;
            }
        }
        self.allSelectedBtn.selected = NO;
    }
}

@end
