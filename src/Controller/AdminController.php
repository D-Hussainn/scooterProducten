<?php

namespace App\Controller;


use App\Entity\Purchase;
use App\Entity\User;
use App\Form\UserType;
use App\Repository\ProductsRepository;
use App\Repository\PurchaseRepository;
use App\Repository\UserRepository;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\Security\Http\Attribute\IsGranted;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;


class AdminController extends AbstractController
{
    #[isGranted('ROLE_ADMIN')]
    #[Route('/admin', name: 'app_admin')]
    public function index(EntityManagerInterface $entityManager, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        $users = $entityManager->getRepository(User::class)->findAll();

        return $this->render('admin/admin.html.twig', [
            'users'=>$users,

        ]);
    }

    #[isGranted('ROLE_ADMIN')]
    #[Route('/admin/order', name: 'app_admin_order')]
    public function order(EntityManagerInterface $entityManager, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        $orders = $entityManager->getRepository(Purchase::class)->findAll();

        return $this->render('admin/adminOrderHome.html.twig', [
            'orders'=>$orders,

        ]);
    }

    #[Route('/admin/remove/{id}', name: 'app_admin_remove')]
    public function remove(EntityManagerInterface $entityManager, int $id,UserRepository $userRepository): Response
    {

        $users = $userRepository->find($id);
        $entityManager->remove($users);

        //We voeren de statements uit (het wordt nog gedelete)
        $entityManager->flush();

        //Uiteraard zetten we een flash-message
        $this->addFlash('danger', 'user is verwijderd');
        return $this->redirectToRoute('app_admin');
    }
    #[Route('/admin/detail/{id}', name: 'app_admin_detail')]
    public function detail(int $id, EntityManagerInterface $entityManager,Request $request,UserRepository $userRepository): Response
    {
        $user = $userRepository->find($id);

        // Handle case where user isn't found
        if (!$user) {
            throw $this->createNotFoundException('User not found.');
        }

        // Create the form with the user
        $form = $this->createForm(UserType::class, $user);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            $this->addFlash('success', 'User has been updated.');
            return $this->redirectToRoute('app_admin'); // Redirect as needed
        }

        return $this->render('admin/adminUserDetail.html.twig', [
            'users' => $user,
            'form' => $form->createView(),
        ]);
    }
    #[Route('/admin/order/detail/{id}', name: 'app_admin_order_detail')]
    public function orderDetail(int $id, EntityManagerInterface $entityManager,Request $request,UserRepository $userRepository, ProductsRepository $productsRepository, PurchaseRepository $purchaseRepository): Response
    {
        $user = $userRepository->find($id);

        $orders = $entityManager->getRepository(Purchase::class)
            ->createQueryBuilder('p')
            ->leftJoin('p.purchaseLines', 'pp') // this must match your Purchase entity property name
            ->addSelect('pp')
            ->leftJoin('pp.product', 'pz') // assuming 'product' is the correct property name in PurchaseLine
            ->addSelect('pz')
            ->where('p.user = :user') // ✅ Correct way to filter by user
            ->setParameter('user', $user)
            ->getQuery()
            ->getResult();

        return $this->render('admin/adminOrderDetail.html.twig', [
            'orders'=>$orders,
        ]);
    }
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


