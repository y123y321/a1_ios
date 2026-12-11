
#import "QYCLA_BubbleView.h"

@interface QYCLA_BubbleView ()

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_leftTopDecorationImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_leftBottomDecorationImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *leftBottom2DecorationImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_rightTopDecorationImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_rightBottomDecorationImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *rightBottom2DecorationImageView;
@end

@implementation QYCLA_BubbleView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_BUserBoxImageView *qyParm_bubbleImageView = [[QYCLA_BUserBoxImageView alloc] init];
    [self addSubview:qyParm_bubbleImageView];
    self.qyParm_bubbleImageView = qyParm_bubbleImageView;
    
    QYCLA_BUserBoxImageView *qyParm_leftTopDecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_leftTopDecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_leftTopDecorationImageView];
    self.qyParm_leftTopDecorationImageView = qyParm_leftTopDecorationImageView;
    
    
    QYCLA_BUserBoxImageView *qyParm_leftBottomDecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_leftBottomDecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_leftBottomDecorationImageView];
    self.qyParm_leftBottomDecorationImageView = qyParm_leftBottomDecorationImageView;
    
    QYCLA_BUserBoxImageView *leftBottom2DecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    leftBottom2DecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:leftBottom2DecorationImageView];
    self.leftBottom2DecorationImageView = leftBottom2DecorationImageView;
    
    QYCLA_BUserBoxImageView *qyParm_rightTopDecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_rightTopDecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_rightTopDecorationImageView];
    self.qyParm_rightTopDecorationImageView = qyParm_rightTopDecorationImageView;
    
    QYCLA_BUserBoxImageView *qyParm_rightBottomDecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_rightBottomDecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_rightBottomDecorationImageView];
    self.qyParm_rightBottomDecorationImageView = qyParm_rightBottomDecorationImageView;
    
    QYCLA_BUserBoxImageView *rightBottom2DecorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    rightBottom2DecorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:rightBottom2DecorationImageView];
    self.rightBottom2DecorationImageView = rightBottom2DecorationImageView;
    
}


- (void)qyFunc_setViewDataWithBubbleId:(NSString *)bubbleId bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel {
    [self qyFunc_setViewDataWithBubbleId:bubbleId bubbleLocalImage:@"" bubbleUrl:bubbleUrl qyParm_gifModel:qyParm_gifModel];

}


- (void)qyFunc_setViewDataWithBubbleId:(NSString *)bubbleId bubbleLocalImage:(NSString *)bubbleLocalImage bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel {
    self.qyParm_gifModel = qyParm_gifModel;
      
    
      if (bubbleUrl.isNotBlank && ![bubbleUrl isEqualToString:@"0"]) {

          
          kWeakObj(self);
          [self.qyParm_bubbleImageView qyFunc_setImageWithUrl:bubbleUrl placeholder:nil completion:^(UIImage * _Nonnull image) {
              kStrongObj(self);
              if (image) {

                  CGFloat width = image.size.width * 0.5;
                  CGFloat height = image.size.height;

                  image = [image resizableImageWithCapInsets:UIEdgeInsetsMake(height * 0.45, width, height * 0.55, width)];
                  
              
                  self.qyParm_bubbleImageView.image = image;
              }
          }];
          
          if (self.qyParm_gifModel.left_top.isNotBlank) {
              [self.qyParm_leftTopDecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.left_top];
              self.qyParm_leftTopDecorationImageView.hidden = NO;
          } else {
              self.qyParm_leftTopDecorationImageView.hidden = YES;
          }
          if (self.qyParm_gifModel.left_bottom.isNotBlank) {
              [self.qyParm_leftBottomDecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.left_bottom];
                self.qyParm_leftBottomDecorationImageView.hidden = NO;
         } else {
            self.qyParm_leftBottomDecorationImageView.hidden = YES;
         }
          if (self.qyParm_gifModel.left_bottom_2.isNotBlank) {
              [self.leftBottom2DecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.left_bottom_2];
              self.leftBottom2DecorationImageView.hidden = NO;
          } else {
              self.leftBottom2DecorationImageView.hidden = YES;
          }
          if (self.qyParm_gifModel.right_top.isNotBlank) {
              [self.qyParm_rightTopDecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.right_top];
              self.qyParm_rightTopDecorationImageView.hidden = NO;
          } else {
              self.qyParm_rightTopDecorationImageView.hidden = YES;
          }
          if (self.qyParm_gifModel.right_bottom.isNotBlank) {
              [self.qyParm_rightBottomDecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.right_bottom];
              self.qyParm_rightBottomDecorationImageView.hidden = NO;
          } else {
              self.qyParm_rightBottomDecorationImageView.hidden = YES;
          }
          if (self.qyParm_gifModel.right_bottom_2.isNotBlank) {
              [self.rightBottom2DecorationImageView qyFunc_setImageWithUrl:self.qyParm_gifModel.right_bottom_2];
            self.rightBottom2DecorationImageView.hidden = NO;
          } else {
              self.rightBottom2DecorationImageView.hidden = YES;
          }
          
       
      } else {
          
          if (bubbleLocalImage.isNotBlank) {
              self.qyParm_bubbleImageView.image = [bubbleLocalImage qyFunc_defaultCapInsetsResizableImage];
          } else {
              if (self.qyParm_isSelf) {
                  self.qyParm_bubbleImageView.image = [kHMD("default_bubble_self") qyFunc_defaultCapInsetsResizableImage];

              } else {
                  self.qyParm_bubbleImageView.image = [kHMD("default_bubble") qyFunc_defaultCapInsetsResizableImage];
              }
          }
          
         self.qyParm_leftTopDecorationImageView.hidden = YES;
         self.qyParm_leftBottomDecorationImageView.hidden = YES;
         self.leftBottom2DecorationImageView.hidden = YES;
         self.qyParm_rightTopDecorationImageView.hidden = YES;
         self.qyParm_rightBottomDecorationImageView.hidden = YES;
         self.rightBottom2DecorationImageView.hidden = YES;
      }
      
      [self setNeedsLayout];
      [self layoutIfNeeded];
}


- (void)qyFunc_setViewDataWithImage:(UIImage *)image{
    self.qyParm_bubbleImageView.image = image;//[image qyFunc_defaultCapInsetsResizableImage];
    self.qyParm_bubbleImageView.contentMode = UIViewContentModeScaleToFill;

   self.qyParm_leftTopDecorationImageView.hidden = YES;
   self.qyParm_leftBottomDecorationImageView.hidden = YES;
   self.leftBottom2DecorationImageView.hidden = YES;
   self.qyParm_rightTopDecorationImageView.hidden = YES;
   self.qyParm_rightBottomDecorationImageView.hidden = YES;
   self.rightBottom2DecorationImageView.hidden = YES;

}


- (void)layoutSubviews {
    [super layoutSubviews];
    
   
    
    CGFloat bubbleImageViewX = kScaleWidth(10);
    CGFloat bubbleImageViewY = kScaleWidth(10);

    CGFloat decorationImageViewX = 0;
    CGFloat decorationImageViewY = 0;
    CGFloat decorationImageViewW = kScaleWidth(30);
    CGFloat decorationImageViewH = kScaleWidth(30);
    CGFloat decorationImageViewH2 = kScaleWidth(48);
    CGFloat space = kScaleWidth(10);

    
    if (self.isRoom) {
        bubbleImageViewX = kScaleWidth(0);
        bubbleImageViewY = 0;
        decorationImageViewW = kScaleWidth(24);
        decorationImageViewH = kScaleWidth(24);
        decorationImageViewH2 = kScaleWidth(38);
        space = kScaleWidth(8);
    }
    
    CGFloat bubbleImageViewW = self.width - bubbleImageViewX * 2;
    CGFloat bubbleImageViewH = self.height - bubbleImageViewY * 2;
    self.qyParm_bubbleImageView.frame = CGRectMake(bubbleImageViewX, bubbleImageViewY, bubbleImageViewW, bubbleImageViewH);
    
    if (self.qyParm_gifModel.left_top.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.left - space;
        decorationImageViewY = self.qyParm_bubbleImageView.top - space;
        
        self.qyParm_leftTopDecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
        
    }
    if (self.qyParm_gifModel.left_bottom.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.left - space;
        decorationImageViewY = self.qyParm_bubbleImageView.bottom + space - decorationImageViewH;
        
        self.qyParm_leftBottomDecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
        
    }
    if (self.qyParm_gifModel.left_bottom_2.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.left - space;
        decorationImageViewY = self.qyParm_bubbleImageView.bottom + space - decorationImageViewH2;
        
        self.leftBottom2DecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH2);
    }
    if (self.qyParm_gifModel.right_top.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.right - decorationImageViewW + space;
        decorationImageViewY = self.qyParm_bubbleImageView.top - space;
        
        self.qyParm_rightTopDecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    }
    if (self.qyParm_gifModel.right_bottom.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.right - decorationImageViewW +space;
        decorationImageViewY = self.qyParm_bubbleImageView.bottom + space - decorationImageViewH;
        self.qyParm_rightBottomDecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    }
    if (self.qyParm_gifModel.right_bottom_2.isNotBlank) {
        decorationImageViewX = self.qyParm_bubbleImageView.right - decorationImageViewW + space;
        decorationImageViewY = self.qyParm_bubbleImageView.bottom + space - decorationImageViewH2;
        
        self.rightBottom2DecorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH2);
    }
    
    
    
    
}
@end

