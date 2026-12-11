
#import "QYCLA_XZHomePagePreView.h"
#import <SVGA.h>
#import "QYCLA_EditAlbumModel.h"

@interface QYCLA_XZHomePagePreView ()

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@property (strong, nonatomic) UIImageView *qyParm_headerImgView;

@property (strong, nonatomic) UIImageView *centerImgView;

@end

@implementation QYCLA_XZHomePagePreView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    NSInteger rand = arc4random() %5 +1;

    self.qyParm_headerImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kstrForMat(kHMD("mine_head_bg"), @(rand).stringValue))];


    [self.containerView addSubview:self.qyParm_headerImgView];
    
    self.centerImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("homePage_img_default")]];

    self.centerImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.containerView addSubview:self.centerImgView];
    
    [self.containerView insertSubview:self.qyParm_previewLabel atIndex:2];
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model withCategory:(NSString *)category {
    
    self.model = model;
    if ([model.ornament_buy_category isEqualToString:kHMD("score")]) {


        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（永久）", model.ornament_sale_score] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@积分（%@天）", model.ornament_sale_score, model.ornament_effective_day] forState:UIControlStateNormal];
        }
        
    } else if ([model.ornament_buy_category isEqualToString:kHMD("coin")]){


        
        [self.qyParm_operationButton setImage:kLitCoinImage forState:UIControlStateNormal];

        [self.qyParm_operationButton setImageEdgeInsets:UIEdgeInsetsMake(0, -3, 0, 0)];
        [self.qyParm_operationButton setTitleEdgeInsets:UIEdgeInsetsMake(0, 3, 0, 0)];
        
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_sale_coin] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（%@天）", model.ornament_sale_coin, model.ornament_effective_day] forState:UIControlStateNormal];
        }
    } else {
        if ([model.ornament_effective_day integerValue] < 0) {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（永久）", model.ornament_subtitle] forState:UIControlStateNormal];
        } else {
            [self.qyParm_operationButton setTitle:[NSString stringWithFormat:@"%@（%@天）", model.ornament_subtitle, model.ornament_effective_day] forState:UIControlStateNormal];
        }
    }
    
    if ([category isEqualToString:kHMD("activity_off_list")]) {

        self.qyParm_operationButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
        self.qyParm_operationButton.qyParm_gradientColorArrays = @[kColor(0xA6A6A6), kColor(0xA6A6A6)];
        
        
        [self.qyParm_operationButton setTitle:@"已结束" forState:UIControlStateNormal];
    }else if ([category isEqualToString:kHMD("activity_on_list")]){

        [self.qyParm_operationButton setTitle:@"去参与" forState:UIControlStateNormal];
    }
    
    
    QYCLA_EditAlbumModel *imgModel = [QYCLA_UserDefaults qyFunc_getUserDetailModel].images.firstObject;
    
    
    NSInteger rand = arc4random() %5 +1;

    [self.qyParm_headerImgView qyFunc_setImageWithUrl:imgModel.user_image_url placeholder:kIMAGEMake(kstrForMat(kHMD("mine_head_bg"), @(rand).stringValue))];


    
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
        }
    } failureBlock:^(NSError * _Nullable error) {
        
    }];
    
}

- (void)qyFunc_operation {
    
    if ([self.model.ornament_buy_category isEqualToString:kHMD("activity")]){

        if ([self.qyParm_operationButton.titleLabel.text isEqualToString:@"已结束"]) {
            return;
        }
        [self qyFunc_hideView];
        if (self.qyParm_pushHandler) {
            self.qyParm_pushHandler();
        }
        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("ornament_id")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_buyDecorationWithParameters:parameters qySucHandler:^(BOOL needUpdate){
        [self qyFunc_hideView];
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
    }];
}

- (SVGAPlayer *)player {
    if (!_player) {
        _player = [[SVGAPlayer alloc]init];
        _player.userInteractionEnabled = false;
        [self.containerView addSubview:_player];
    }
    return _player;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerViewW = kScaleWidth(275);
    CGFloat containerViewH = kScaleWidth(526);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
    
    
    CGFloat previewLabelW = kScaleWidth(50);
    CGFloat previewLabelH = kScaleWidth(22);
    CGFloat previewLabelX = containerViewW - previewLabelW - kScaleWidth(15);
    CGFloat previewLabelY = kScaleWidth(15);
    self.qyParm_previewLabel.frame = CGRectMake(previewLabelX, previewLabelY, previewLabelW, previewLabelH);
    [self.qyParm_previewLabel qyFunc_cornerAllCornersWithCornerRadius:previewLabelH * 0.5];
    
    
    CGFloat buyButtonH = kScaleWidth(46);
    CGFloat buyButtonW = self.containerView.width;
    CGFloat buyButtonX = (self.containerView.width - buyButtonW) * 0.5;
    CGFloat buyButtonY = self.containerView.height - buyButtonH;
    self.qyParm_operationButton.frame = CGRectMake(buyButtonX, buyButtonY, buyButtonW, buyButtonH);
    
    
    CGFloat headerImgW = kScaleWidth(275);
    CGFloat headerImgH = kScaleWidth(240);
    CGFloat headerImgX = 0;
    CGFloat headerImgY = 0;
    self.qyParm_headerImgView.frame = CGRectMake(headerImgX, headerImgY, headerImgW, headerImgH);
    
    self.centerImgView.frame = self.containerView.bounds;
    self.centerImgView.height = self.containerView.height - buyButtonH;
    
    self.player.frame = self.containerView.bounds;
}

@end
