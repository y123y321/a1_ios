//
//  BannerCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 6/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "BannerCollectionViewCell.h"

@interface BannerCollectionViewCell ()
@property (nonatomic,strong) UIImageView *img;

@end

@implementation BannerCollectionViewCell




- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.img = [[UIImageView alloc] init];
        self.img.contentMode = UIViewContentModeScaleAspectFill;
        self.img.layer.cornerRadius = kScaleWidth(12);
        self.img.layer.masksToBounds = true;
        [self.contentView addSubview:self.img];
        [self.img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.offset(0);
        }];
    }
    return self;
}


-(void)setImageUrl:(NSString *)imageUrl{
    _imageUrl = imageUrl;
    
    [self.img qyFunc_setImageWithUrl:imageUrl];
}

@end
