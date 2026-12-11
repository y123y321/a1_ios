//
//  YZEVoiceRoomTotalDateButton.m
//  QYPUCT
//
//  Created by panda on 31/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "YZEVoiceRoomTotalDateButton.h"

@interface YZEVoiceRoomTotalDateButton()
@end


@implementation YZEVoiceRoomTotalDateButton

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.layer.masksToBounds = YES;
        self.layer.borderWidth = 1;
        self.layer.borderColor = kLineColor.CGColor;
        self.layer.cornerRadius = kScaleWidth(4);
        
        self.titleLabel.font = kGlobelRegularFont(12);
        [self setTitleColor:kTitleColor222 forState:UIControlStateNormal];
        
        [self setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_total_date")] forState:UIControlStateNormal];

        UILabel *qyParm_dateLabel = [[UILabel alloc] init];
        qyParm_dateLabel.font = kGlobelRegularFont(12);
        qyParm_dateLabel.textColor = kTitleColor666;
        [self addSubview:qyParm_dateLabel];
        self.qyParm_dateLabel = qyParm_dateLabel;
        
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat dateLabelX = kScaleWidth(91);
    
    CGFloat titleLabelX = kScaleWidth(14);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = dateLabelX - titleLabelX;
    CGFloat titleLabelH = self.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat imageViewW = kScaleWidth(18);
    CGFloat imageViewH = kScaleWidth(16);
    CGFloat imageViewX = self.width - imageViewW - kScaleWidth(14);
    CGFloat imageViewY = (self.height - imageViewH) * 0.5;
    self.imageView.frame = CGRectMake(imageViewX, imageViewY, imageViewW, imageViewH);
    

    CGFloat dateLabelY = 0;
    CGFloat dateLabelW = self.imageView.left - dateLabelX;
    CGFloat dateLabelH = self.height - dateLabelY * 2;
    self.qyParm_dateLabel.frame = CGRectMake(dateLabelX, dateLabelY, dateLabelW, dateLabelH);
    
}

@end
