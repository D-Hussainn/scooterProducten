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
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        return $this->render('main/index.html.twig', [
            'products' => $productsRepository->findAll(),
            'amount' => $cartSessionStorage->getNumberOfProductInCart(),
            'shoppingCart'=>$shoppingCart,
        ]);
    }

    // New route for cilinder.html.twig
    #[Route('/cilinder', name: 'app_cilinder')]
    public function cilinder(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $cilinder = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'cilinder']);

        return $this->render('main/cilinder.html.twig', [
            'cilinders' => $cilinder,
        ]);
    }

    #[Route('/krukas', name: 'app_krukas')]
    public function krukas(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $krukas = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'krukas']);

        return $this->render('main/krukas.html.twig', [
            'krukas' => $krukas,
        ]);
    }

    #[Route('/carbratuer', name: 'app_carbratuer')]
    public function carbratuer(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $carbratuer = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'carburateur']);

        return $this->render('main/carbratuer.html.twig', [
            'carburateurs' => $carbratuer,
        ]);
    }

    #[Route('/carter', name: 'app_carter')]
    public function carter(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $carter = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'carter']);

        return $this->render('main/carter.html.twig', [
            'carters' => $carter,
        ]);
    }

    #[Route('/uitlaat', name: 'app_uitlaat')]
    public function uitlaat(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $uitlaat = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'uitlaat']);

        return $this->render('main/uitlaat.html.twig', [
            'uitlaats' => $uitlaat,
        ]);
    }

    #[Route('/overbrenging', name: 'app_overbrenging')]
    public function overbrenging(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $overbrenging = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'overbrenging']);

        return $this->render('main/overbrenging.html.twig', [
            'overbrengings' => $overbrenging,
        ]);
    }

    #[Route('/ontsteking', name: 'app_ontsteking')]
    public function ontsteking(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $ontsteking = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'ontsteking']);

        return $this->render('main/ontsteking.html.twig', [
            'ontstekings' => $ontsteking,
        ]);
    }

    #[Route('/vertanding', name: 'app_vertanding')]
    public function vertanding(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $vertanding = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'vertanding']);

        return $this->render('main/vertanding.html.twig', [
            'vertandings' => $vertanding,
        ]);
    }

    #[Route('/frame', name: 'app_frame')]
    public function frame(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $frame = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'frame']);

        return $this->render('main/frame.html.twig', [
            'frames' => $frame,
        ]);
    }

    #[Route('/rem', name: 'app_rem')]
    public function rem(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $rem = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'rem']);

        return $this->render('main/rem.html.twig', [
            'rems' => $rem,
        ]);
    }

    #[Route('/revisieset', name: 'app_revisieset')]
    public function revisieset(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $revisieset = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'revisieset']);

        return $this->render('main/revisieset.html.twig', [
            'revisiesets' => $revisieset,
        ]);
    }

    #[Route('/onderhoud', name: 'app_onderhoud')]
    public function onderhoud(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $onderhoud = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'onderhoud']);

        return $this->render('main/onderhoud.html.twig', [
            'onderhouds' => $onderhoud,
        ]);
    }

    #[Route('/koppeling', name: 'app_koppeling')]
    public function koppeling(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $koppeling = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'koppeling']);

        return $this->render('main/koppeling.html.twig', [
            'koppelings' => $koppeling,
        ]);
    }

    #[Route('/beplating', name: 'app_beplating')]
    public function beplating(EntityManagerInterface $entityManager ,Request $request): Response
    {
        $beplating = $entityManager->getRepository(Subcategorie::class)->findBy(['category' => 'beplating']);

        return $this->render('main/beplating.html.twig', [
            'beplatings' => $beplating,
        ]);
    }


}
