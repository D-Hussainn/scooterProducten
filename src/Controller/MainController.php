<?php

namespace App\Controller;

use App\Entity\Subcategorie;
use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class MainController extends AbstractController
{
    #[Route('/', name: 'app_main')]
    public function index(CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        if ($this->getUser()) {
            if ($this->isGranted("ROLE_ADMIN")) {
                return $this->redirectToRoute('app_admin');
            }
            // 👇 Return for logged-in normal users
            return $this->render('main/index.html.twig', [
                'products' => $productsRepository->findAll(),
                'amount' => $cartSessionStorage->getNumberOfProductInCart(),
                'shoppingCart' => $shoppingCart,
            ]);
        }

        // 👇 Return for not logged-in users
        return $this->render('main/index.html.twig', [
            'products' => $productsRepository->findAll(),
            'amount' => $cartSessionStorage->getNumberOfProductInCart(),
            'shoppingCart' => $shoppingCart,
        ]);
    }





    // New route for cilinder.html.twig
    #[Route('/cilinder', name: 'app_cilinder')]
    public function cilinder(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $cilinder = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'cilinder']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        return $this->render('main/cilinder.html.twig', [
            'cilinders' => $cilinder,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/krukas', name: 'app_krukas')]
    public function krukas(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $krukas = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'krukas']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/krukas.html.twig', [
            'krukas' => $krukas,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/carbratuer', name: 'app_carbratuer')]
    public function carbratuer(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $carbratuer = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'carburateur']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/carbratuer.html.twig', [
            'carburateurs' => $carbratuer,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/carter', name: 'app_carter')]
    public function carter(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $carter = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'carter']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/carter.html.twig', [
            'carters' => $carter,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/uitlaat', name: 'app_uitlaat')]
    public function uitlaat(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $uitlaat = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'uitlaat']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/uitlaat.html.twig', [
            'uitlaats' => $uitlaat,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/overbrenging', name: 'app_overbrenging')]
    public function overbrenging(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $overbrenging = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'overbrenging']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/overbrenging.html.twig', [
            'overbrengings' => $overbrenging,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/ontsteking', name: 'app_ontsteking')]
    public function ontsteking(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $ontsteking = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'ontsteking']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/ontsteking.html.twig', [
            'ontstekings' => $ontsteking,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/vertanding', name: 'app_vertanding')]
    public function vertanding(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $vertanding = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'vertanding']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/vertanding.html.twig', [
            'vertandings' => $vertanding,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/frame', name: 'app_frame')]
    public function frame(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $frame = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'frame']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/frame.html.twig', [
            'frames' => $frame,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/rem', name: 'app_rem')]
    public function rem(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $rem = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'rem']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/rem.html.twig', [
            'rems' => $rem,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/revisieset', name: 'app_revisieset')]
    public function revisieset(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $revisieset = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'revisieset']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/revisieset.html.twig', [
            'revisiesets' => $revisieset,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/onderhoud', name: 'app_onderhoud')]
    public function onderhoud(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $onderhoud = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'onderhoud']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/onderhoud.html.twig', [
            'onderhouds' => $onderhoud,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/koppeling', name: 'app_koppeling')]
    public function koppeling(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $koppeling = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'koppeling']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/koppeling.html.twig', [
            'koppelings' => $koppeling,
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    #[Route('/beplating', name: 'app_beplating')]
    public function beplating(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $beplating = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'beplating']);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('main/beplating.html.twig', [
            'beplatings' => $beplating,
            'shoppingCart'=>$shoppingCart,
        ]);
    }


}
