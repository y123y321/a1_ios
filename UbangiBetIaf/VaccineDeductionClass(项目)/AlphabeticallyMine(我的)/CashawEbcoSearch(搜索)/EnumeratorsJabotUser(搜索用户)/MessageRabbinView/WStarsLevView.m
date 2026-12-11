//
//  WStarsLevView.m
//  QYPUCT
//
//  Created by wqw on 2022/3/4.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "WStarsLevView.h"
#import "WHC_AutoLayout.h"


@interface WStarsLevView()

@end


@implementation WStarsLevView




- (instancetype)init
{
    self = [super init];
    if (self) {
    }
    return self;
}

- (void)ksetLevel:(NSString *)level{
    
    if (!level.isNotBlank || [level isEqualToString:@"0"]) {
        self.size = CGSizeMake(0, 0);
        return;
    }
    
    NSInteger lev = level.integerValue;
    
    NSInteger starnum = lev % 5;
    NSInteger monnum = 0;
    NSInteger sunum =  0;
    NSInteger kingum = 0;
    
    if (lev < 5) {
    }else if (lev >= 5 && lev < 25){
        monnum = lev / 5;
    }else if (lev >=25){
        monnum = lev % 25 / 5;
        sunum = lev / 25;
        
        
        if (lev >= 75) {
            sunum = lev % 75 / 25;
            kingum = lev / 75;
        }
    }

    
    NSMutableArray *arr = @[].mutableCopy;
    [self addObjByArr:arr withCount:kingum andIndex:4];
    [self addObjByArr:arr withCount:sunum andIndex:3];
    [self addObjByArr:arr withCount:monnum andIndex:2];
    [self addObjByArr:arr withCount:starnum andIndex:1];

    
    UIScrollView *scrView = [UIScrollView new];
    [self addSubview:scrView];
    scrView.showsVerticalScrollIndicator = false;
    scrView.showsHorizontalScrollIndicator = false;

    [scrView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    CGFloat left = 0;
    for (int index = 0; index < arr.count; index++) {
        UIImageView *img12 = arr[index];
        [scrView addSubview:img12];
        img12.whc_SizeWH(kScaleWidth(16)).whc_LeftSpace(left).whc_TopSpace(0);
        left += kScaleWidth(20);
    }
    scrView.contentSize = CGSizeMake(left, kScaleWidth(16));;
    if (left > kScaleWidth(180)) {
        self.size = CGSizeMake(kScaleWidth(180), kScaleWidth(16));
    }else{
        self.size = CGSizeMake(left, kScaleWidth(16));
    }
}


- (void)addObjByArr:(NSMutableArray *)arr withCount:(NSInteger)count andIndex:(NSInteger)index {
    if (count > 0) {
        for (int i = 0; i<count; i++) {
            UIImageView *img1 = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("task_star"), @(index).stringValue)];
            [arr addObject:img1];
        }
    }
}


@end
