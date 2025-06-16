<?php

namespace App\Controller;

use App\Entity\Purchase;
use App\Repository\ProductsRepository;
use App\Repository\PurchaseRepository;
use Symfony\Component\Security\Http\Attribute\IsGranted;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;


class AdminController extends AbstractController
{
    #[isGranted('ROLE_ADMIN')]
    #[Route('/admin', name: 'app_admin')]
    public function index(EntityManagerInterface $entityManager, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        $orders = $entityManager->getRepository(Purchase::class)->findAll();
        return $this->render('admin/admin.html.twig', [
            'controller_name' => 'AdminController',
            'orders'=>$orders,
            'products' => $productsRepository->findAll(),
            'purchase' => $purchaseRepository->findAll(),
        ]);
    }

//    #[Route('/admin/remove/{id}', name: 'app_admin_remove')]
//    public function remove(EntityManagerInterface $entityManager, int $id): Response
//    {
//
//        $pokemon = $entityManager->getRepository(Pokemon::class)->find($id);
//        $entityManager->remove($pokemon);
//
//        //We voeren de statements uit (het wordt nog gedelete)
//        $entityManager->flush();
//
//        //Uiteraard zetten we een flash-message
//        $this->addFlash('danger', 'Pokemon is verwijderd');
//        return $this->redirectToRoute('app_admin');
//    }
//
//
//    #[Route('/admin/detail/{id}', name: 'app_admin_detail')]
//    public function detail(int $id, PokemonRepository $pokemonRepository): Response
//    {
//        $pokemon = $pokemonRepository->find($id);
//
//
//        return $this->render('admin/detail.html.twig', [
//            'pokemon' => $pokemon,
//        ]);
//    }
//
//
//    #[Route('/admin/edit/{id}', name: 'app_admin_edit')]
//    public function edit(int $id, PokemonRepository $pokemonRepository): Response
//    {
//        $pokemon = $pokemonRepository->find($id);
//
//        return $this->render('admin/edit.html.twig', [
//            'pokemon' => $pokemon,
//        ]);
//    }
}


