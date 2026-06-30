using ProductApi.Models;

namespace ProductApi.Services
{
    public class AppuserService : IAppuserService
    {
        private readonly AppuserDbService _dbService;

        public AppuserService(AppuserDbService dbService)
        {
            _dbService = dbService;
        }

        public IEnumerable<Appuser> GetAll()
        {
            return _dbService.GetAll();
        }

        public Appuser? GetById(int id)
        {
            return _dbService.GetById(id);
        }

        public Appuser Create(Appuser user)
        {
            return _dbService.Create(user);
        }

        public bool Update(int id, Appuser user)
        {
            return _dbService.Update(id, user);
        }

        public bool Delete(int id)
        {
            return _dbService.Delete(id);
        }
    }
}