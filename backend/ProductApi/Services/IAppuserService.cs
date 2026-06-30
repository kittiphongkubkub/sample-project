using ProductApi.Models;

namespace ProductApi.Services
{
    public interface IAppuserService
    {
        IEnumerable<Appuser> GetAll();

        Appuser? GetById(int id);

        Appuser Create(Appuser user);

        bool Update(int id, Appuser user);

        bool Delete(int id);
    }
}