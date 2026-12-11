
typedef NS_ENUM(NSInteger, YZEMyMusicSortType) {
    
    YZEMyMusicSortCycle,
    
    YZEMyMusicSortSingle,
    
    YZEMyMusicSortRandom
    
};

typedef NS_ENUM(NSInteger, YZEMyMusicStatus) {
    
    YZEMyMusicStop,
    
    YZEMyMusicPlaying,
    
    YZEMyMusicPause,
    
};



#import <Foundation/Foundation.h>
@interface QYCLA_MyMusicModel : NSObject


@property (nonatomic, copy) NSString *currentMusicName;
@property (nonatomic, copy) NSString *currentMusicPath;
@property (nonatomic, assign) float currentVolume;

@property (nonatomic, assign) float captureVolume;

@property (nonatomic, assign) float lastVolume;
@property (nonatomic, assign) float totalTime;
@property (nonatomic, assign) float currentTime;
@property (nonatomic, assign) NSInteger currentIndex;
@property (nonatomic, assign) YZEMyMusicStatus status;
@property (nonatomic, assign) YZEMyMusicSortType sortType;

@end


