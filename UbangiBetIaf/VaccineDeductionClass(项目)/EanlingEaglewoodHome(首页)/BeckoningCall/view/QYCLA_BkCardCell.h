//
//  QYCLA_BkCardCell.h
//  QYPUCT
//
//  Created by wqw on 2022/3/25.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_XdlmCardModel,QYCLA_XdlmCardConfigModel;
@interface QYCLA_BkCardCell : UICollectionViewCell

@property(nonatomic, assign) BOOL isHome;

@property(nonatomic, assign) BOOL isXdlm;

- (void)ksetDataModel:(QYCLA_XdlmCardModel *)model ;

- (void)ksetConfigModel:(QYCLA_XdlmCardConfigModel *)model ;


@property(nonatomic, assign) BOOL isSelect;

@property(nonatomic, copy) void (^clickMatch)(void);


- (void)changeVoice;

@end

NS_ASSUME_NONNULL_END
