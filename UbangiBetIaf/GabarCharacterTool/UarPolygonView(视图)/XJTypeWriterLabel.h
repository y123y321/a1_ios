
#import <UIKit/UIKit.h>
#import <AudioToolbox/AudioToolbox.h>
typedef void (^XJTypewriteEffectBlock)(void);

@interface XJTypeWriterLabel : UILabel
{
    SystemSoundID  soundID;
}



@property (nonatomic) NSTimeInterval typewriteTimeInterval;




@property (nonatomic) int currentIndex;




@property (nonatomic, strong) UIColor *typewriteEffectColor;




@property (nonatomic) BOOL hasSound;




@property (nonatomic, copy) XJTypewriteEffectBlock typewriteEffectBlock;




-(void)startTypewrite;

@end
