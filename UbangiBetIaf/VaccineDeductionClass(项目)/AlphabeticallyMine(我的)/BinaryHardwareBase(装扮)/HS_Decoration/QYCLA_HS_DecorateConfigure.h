
#ifndef QYCLA_HS_DecorateConfigure_h
#define QYCLA_HS_DecorateConfigure_h

typedef NS_ENUM(NSInteger, HSDecorationCate) {
    HSDecorationCateAvatar,
    HSDecorationCateLightWave,
    HSDecorationCateTitle,
    HSDecorationCateRide,
    HSDecorationCateHold,
    HSDecorationCateEntrance,
    HSDecorationCateMainPage,
    HSDecorationCateBubble,
    HSDecorationCateScore,
    HSDecorationCatePersonalNum,
    HSDecorationCateRoomNum,
};


typedef void(^DecorationEffectiveConfirmBlock)(void);

#define kMyDecorateCollectCellWidth (kWidth - kScaleWidth(12.0*2 + 6.0))/2.0
#define kMyDecorateCollectCell @"QYCLA_HS_MyDecorateColelctCell"
#define kMyDecorateListCell @"QYCLA_HS_MyDecorateListCell"


@protocol QYCLA_HS_MyDecorateChildControllerDelegate <NSObject>

@end

#import "QYCLA_DecorationBaseModel.h"
#import "QYCLA_NumberBaseModel.h"




#endif 

