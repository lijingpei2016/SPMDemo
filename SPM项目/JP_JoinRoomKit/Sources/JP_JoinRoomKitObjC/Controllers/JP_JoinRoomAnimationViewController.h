//
//  JP_JoinRoomAnimationViewController.h
//  JP_JoinRoomKit — 覆盖层动画（Controllers）
//

#import <UIKit/UIKit.h>

@interface JP_JoinRoomAnimationViewController : UIViewController

- (void)playAnimationWithUsername:(NSString *)username duration:(NSTimeInterval)duration completion:(void (^ _Nullable)(void))completion;

@end
