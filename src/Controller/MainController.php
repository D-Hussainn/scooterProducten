<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class MainController extends AbstractController
{
    #[Route('/', name: 'app_main')]
    public function index(): Response
    {
        return $this->render('main/index.html.twig', [
            'controller_name' => 'MainController',
        ]);
    }

    // New route for cilinder.html.twig
    #[Route('/cilinder', name: 'app_cilinder')]
    public function cilinder(): Response
    {
        return $this->render('main/cilinder.html.twig');
    }

    #[Route('/krukas', name: 'app_krukas')]
    public function krukas(): Response
    {
        return $this->render('main/krukas.html.twig');
    }

    #[Route('/carbratuer', name: 'app_carbratuer')]
    public function carbratuer(): Response
    {
        return $this->render('main/carbratuer.html.twig');
    }

    #[Route('/carter', name: 'app_carter')]
    public function carter(): Response
    {
        return $this->render('main/carter.html.twig');
    }

    #[Route('/uitlaat', name: 'app_uitlaat')]
    public function uitlaat(): Response
    {
        return $this->render('main/uitlaat.html.twig');
    }

    #[Route('/overbrenging', name: 'app_overbrenging')]
    public function overbrenging(): Response
    {
        return $this->render('main/overbrenging.html.twig');
    }

    #[Route('/ontsteking', name: 'app_ontsteking')]
    public function ontsteking(): Response
    {
        return $this->render('main/ontsteking.html.twig');
    }

    #[Route('/vertanding', name: 'app_vertanding')]
    public function vertanding(): Response
    {
        return $this->render('main/vertanding.html.twig');
    }

    #[Route('/frame', name: 'app_frame')]
    public function frame(): Response
    {
        return $this->render('main/frame.html.twig');
    }
}
