//  Copyright © 2017年 https://www.jianshu.com/u/e15d1f644bea All rights reserved.

#import <UIKit/UIKit.h>


typedef enum {
    WSLWaterFlowVerticalEqualWidth = 0, 


    WSLWaterFlowHorizontalEqualHeight = 1, 


    WSLWaterFlowVerticalEqualHeight = 2,  


    WSLWaterFlowHorizontalGrid = 3,  


    WSLLineWaterFlow = 4 


} WSLWaterFlowLayoutStyle; 

@class QYCLA_WSLWaterFlowLayout;

@protocol WSLWaterFlowLayoutDelegate <NSObject>




- (CGSize)waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath;




-(CGSize )waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForHeaderViewInSection:(NSInteger)section;



-(CGSize )waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForFooterViewInSection:(NSInteger)section;

@optional 



-(CGFloat)columnCountInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout;



-(CGFloat)rowCountInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout;




-(CGFloat)columnMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout;



-(CGFloat)rowMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout;



-(UIEdgeInsets)edgeInsetInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout;

@end

@interface QYCLA_WSLWaterFlowLayout : UICollectionViewLayout




@property (nonatomic, weak) id<WSLWaterFlowLayoutDelegate> delegate;



@property (nonatomic, assign) WSLWaterFlowLayoutStyle  qyParm_flowLayoutStyle;

@end
