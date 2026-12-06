<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:lxslt="http://xml.apache.org/xslt" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:result="http://www.example.com/results" extension-element-prefixes="result xsl xsi ihtkk" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_06TNCN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:variable name="header" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01] Kỳ tính thuế:</b>
						<xsl:if test="$kieuKy='M'"> Tháng <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						</xsl:if>
						<xsl:if test="$kieuKy='Q'"> Quý <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						</xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:choose>
							<xsl:when test="$ttkthue/TKhaiThue/loaiTKhai='B'">
								<b>[02]</b> Lần đầu: [ ] <b>[03]</b> Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]</xsl:when>
							<xsl:otherwise>
								<b>[02]</b> Lần đầu: [X] <b>[03]</b> Bổ sung lần thứ: [ ]</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[07]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
					<td>
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[09]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10]</b> Email: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[11]</b> Tên tổ chức khai thay (nếu có): <xsl:value-of select="$header/ct11"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12]</b> Mã số thuế: <xsl:value-of select="$header/ct12"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[13]</b> Địa chỉ: <xsl:value-of select="$header/ct13"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[14]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$header/ct14_tenXa"/>
					</td>
					<td>
						<b>[15]</b> Tỉnh/Thành phố: <xsl:value-of select="$header/ct15_ten"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>[16]</b> Điện thoại: <xsl:value-of select="$header/ct16"/>
					</td>
					<td>
						<b>[17]</b> Email: <xsl:value-of select="$header/ct17"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[18]</b> Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[19]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[20]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ttkthue/DLyThue/ngayKyHDDLyThue,'dd/mm/yyyy')"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
     <xsl:template name="tkhaiFooter_06TNCN_TT89">
		<xsl:variable name="k" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
		<div class="footer_div">
			<table width="100%">
				<tr>
					<td width="35%">
						<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
					</td>
					<td width="65%" class="align-c">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($k/TKhaiThue/ngayKy,'yyyy')"/>
						</i>
					</td>
				</tr>
				<tr>
					<td>Họ và tên: <xsl:value-of select="$k/DLyThue/NVienDLy/tenNVienDLyThue"/>
						<br/>Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$k/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<td class="align-c">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ hoặc TỔ CHỨC KHAI THAY</b>
						<br/>
						<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i>
						<br/>
						<br/>
						<xsl:value-of select="$k/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template> 
  <xsl:template match="/">
    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
    <xsl:variable name="ps" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoPhatSinh"/>
    <xsl:variable name="lk" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/SoLuyke"/>
    <xsl:variable name="mota" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
    <xsl:call-template name="tkhaiHeader_06TNCN_TT89">
      <xsl:with-param name="mauTKhai" select="'06/TNCN'"/>
      <xsl:with-param name="moTaBieuMau" select="$mota"/>
      <xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức, cá nhân trả thu nhập khấu trừ thuế đối với thu nhập của cá nhân cư trú và cá nhân không cư trú bao gồm: từ đầu tư vốn, từ chuyển nhượng chứng khoán, từ nhận cổ phiếu thưởng của người lao động và cổ phiếu ESOP, từ bản quyền, từ nhượng quyền thương mại, từ trúng thưởng, từ chuyển nhượng tên miền quốc gia Việt Nam “.vn”, từ chuyển nhượng kết quả giảm phát thải nhà kính, tín chỉ các bon, từ chuyển nhượng tài sản số; thu nhập từ kinh doanh của cá nhân không cư trú; tổ chức, cá nhân nhận chuyển nhượng vốn của cá nhân không cư trú)'"/>
    </xsl:call-template>
    <div class="ndungtkhai_div">
      <div class="content">
        <div class="align-r">
          <i>Đơn vị tiền: Đồng Việt Nam</i>
        </div>
        <table class="tkhai_table">
          <tr>
            <td class="align-c">
              <b>STT</b>
            </td>
            <td class="align-c">
              <b>Chỉ tiêu</b>
            </td>
            <td class="align-c">
              <b>Mã chỉ tiêu</b>
            </td>
            <td class="align-c">
              <b>Số phát sinh</b>
            </td>
            <td class="align-c">
              <b>Số luỹ kế</b>
            </td>
          </tr>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'I'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ đầu tư vốn'"/>
            <xsl:with-param name="m1" select="21"/>
            <xsl:with-param name="m2" select="22"/>
            <xsl:with-param name="m3" select="23"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct21"/>
            <xsl:with-param name="p2" select="$ps/ct22"/>
            <xsl:with-param name="p3" select="$ps/ct23"/>
            <xsl:with-param name="l1" select="$lk/ct21"/>
            <xsl:with-param name="l2" select="$lk/ct22"/>
            <xsl:with-param name="l3" select="$lk/ct23"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'II'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng chứng khoán'"/>
            <xsl:with-param name="m1" select="24"/>
            <xsl:with-param name="m2" select="25"/>
            <xsl:with-param name="m3" select="26"/>
            <xsl:with-param name="t2" select="'Tổng giá trị chuyển nhượng chứng khoán'"/>
            <xsl:with-param name="p1" select="$ps/ct24"/>
            <xsl:with-param name="p2" select="$ps/ct25"/>
            <xsl:with-param name="p3" select="$ps/ct26"/>
            <xsl:with-param name="l1" select="$lk/ct24"/>
            <xsl:with-param name="l2" select="$lk/ct25"/>
            <xsl:with-param name="l3" select="$lk/ct26"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'III'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ nhận cổ phiếu thưởng và cổ phiếu ESOP'"/>
            <xsl:with-param name="m1" select="27"/>
            <xsl:with-param name="m2" select="28"/>
            <xsl:with-param name="m3" select="29"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập chịu thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct27"/>
            <xsl:with-param name="p2" select="$ps/ct28"/>
            <xsl:with-param name="p3" select="$ps/ct29"/>
            <xsl:with-param name="l1" select="$lk/ct27"/>
            <xsl:with-param name="l2" select="$lk/ct28"/>
            <xsl:with-param name="l3" select="$lk/ct29"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'IV'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ bản quyền, nhượng quyền thương mại'"/>
            <xsl:with-param name="m1" select="30"/>
            <xsl:with-param name="m2" select="31"/>
            <xsl:with-param name="m3" select="32"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct30"/>
            <xsl:with-param name="p2" select="$ps/ct31"/>
            <xsl:with-param name="p3" select="$ps/ct32"/>
            <xsl:with-param name="l1" select="$lk/ct30"/>
            <xsl:with-param name="l2" select="$lk/ct31"/>
            <xsl:with-param name="l3" select="$lk/ct32"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'V'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ trúng thưởng'"/>
            <xsl:with-param name="m1" select="33"/>
            <xsl:with-param name="m2" select="34"/>
            <xsl:with-param name="m3" select="35"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct33"/>
            <xsl:with-param name="p2" select="$ps/ct34"/>
            <xsl:with-param name="p3" select="$ps/ct35"/>
            <xsl:with-param name="l1" select="$lk/ct33"/>
            <xsl:with-param name="l2" select="$lk/ct34"/>
            <xsl:with-param name="l3" select="$lk/ct35"/>
          </xsl:call-template>
          <xsl:call-template name="nhom5">
            <xsl:with-param name="ps" select="$ps"/>
            <xsl:with-param name="lk" select="$lk"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'VII'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng vốn của cá nhân không cư trú'"/>
            <xsl:with-param name="m1" select="41"/>
            <xsl:with-param name="m2" select="42"/>
            <xsl:with-param name="m3" select="43"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct41"/>
            <xsl:with-param name="p2" select="$ps/ct42"/>
            <xsl:with-param name="p3" select="$ps/ct43"/>
            <xsl:with-param name="l1" select="$lk/ct41"/>
            <xsl:with-param name="l2" select="$lk/ct42"/>
            <xsl:with-param name="l3" select="$lk/ct43"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'VIII'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tên miền quốc gia Việt Nam “.vn”'"/>
            <xsl:with-param name="m1" select="44"/>
            <xsl:with-param name="m2" select="45"/>
            <xsl:with-param name="m3" select="46"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct44"/>
            <xsl:with-param name="p2" select="$ps/ct45"/>
            <xsl:with-param name="p3" select="$ps/ct46"/>
            <xsl:with-param name="l1" select="$lk/ct44"/>
            <xsl:with-param name="l2" select="$lk/ct45"/>
            <xsl:with-param name="l3" select="$lk/ct46"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'IX'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng kết quả giảm phát thải nhà kính, tín chỉ các bon'"/>
            <xsl:with-param name="m1" select="47"/>
            <xsl:with-param name="m2" select="48"/>
            <xsl:with-param name="m3" select="49"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct47"/>
            <xsl:with-param name="p2" select="$ps/ct48"/>
            <xsl:with-param name="p3" select="$ps/ct49"/>
            <xsl:with-param name="l1" select="$lk/ct47"/>
            <xsl:with-param name="l2" select="$lk/ct48"/>
            <xsl:with-param name="l3" select="$lk/ct49"/>
          </xsl:call-template>
          <xsl:call-template name="nhom3">
            <xsl:with-param name="so" select="'X'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tài sản số'"/>
            <xsl:with-param name="m1" select="50"/>
            <xsl:with-param name="m2" select="51"/>
            <xsl:with-param name="m3" select="52"/>
            <xsl:with-param name="t2" select="'Tổng thu nhập tính thuế TNCN'"/>
            <xsl:with-param name="p1" select="$ps/ct50"/>
            <xsl:with-param name="p2" select="$ps/ct51"/>
            <xsl:with-param name="p3" select="$ps/ct52"/>
            <xsl:with-param name="l1" select="$lk/ct50"/>
            <xsl:with-param name="l2" select="$lk/ct51"/>
            <xsl:with-param name="l3" select="$lk/ct52"/>
          </xsl:call-template>
        </table>
      </div>
    </div>
    <xsl:call-template name="tkhaiFooter_06TNCN_TT89"/>
    <table style="page-break-inside:avoid;width:100%">
      <tr>
        <td>
          <div id="sigDiv"/>
        </td>
      </tr>
    </table>
  </xsl:template>
  <xsl:template name="td">
    <xsl:param name="stt"/>
    <xsl:param name="ten"/>
    <xsl:param name="ma"/>
    <xsl:param name="p"/>
    <xsl:param name="l"/>
    <tr>
      <td class="align-c">
        <xsl:value-of select="$stt"/>
      </td>
      <td>
        <xsl:value-of select="$ten"/>
      </td>
      <td class="align-c">
        <b>[<xsl:value-of select="$ma"/>]</b>
      </td>
      <td class="align-r">
        <xsl:value-of select="ihtkk:formatNumber($p)"/>
      </td>
      <td class="align-r">
        <xsl:value-of select="ihtkk:formatNumber($l)"/>
      </td>
    </tr>
  </xsl:template>
  <xsl:template name="nhom3">
    <xsl:param name="so"/>
    <xsl:param name="ten"/>
    <xsl:param name="m1"/>
    <xsl:param name="m2"/>
    <xsl:param name="m3"/>
    <xsl:param name="t2"/>
    <xsl:param name="p1"/>
    <xsl:param name="p2"/>
    <xsl:param name="p3"/>
    <xsl:param name="l1"/>
    <xsl:param name="l2"/>
    <xsl:param name="l3"/>
    <tr>
      <td class="align-c">
        <b>
          <xsl:value-of select="$so"/>
        </b>
      </td>
      <td colspan="4">
        <b>
          <xsl:value-of select="$ten"/>
        </b>
      </td>
    </tr>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="1"/>
      <xsl:with-param name="ten" select="'Tổng số cá nhân có thu nhập'"/>
      <xsl:with-param name="ma" select="$m1"/>
      <xsl:with-param name="p" select="$p1"/>
      <xsl:with-param name="l" select="$l1"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="2"/>
      <xsl:with-param name="ten" select="$t2"/>
      <xsl:with-param name="ma" select="$m2"/>
      <xsl:with-param name="p" select="$p2"/>
      <xsl:with-param name="l" select="$l2"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="3"/>
      <xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
      <xsl:with-param name="ma" select="$m3"/>
      <xsl:with-param name="p" select="$p3"/>
      <xsl:with-param name="l" select="$l3"/>
    </xsl:call-template>
  </xsl:template>
  <xsl:template name="nhom5">
    <xsl:param name="ps"/>
    <xsl:param name="lk"/>
    <tr>
      <td class="align-c">
        <b>VI</b>
      </td>
      <td colspan="4">
        <b>Doanh thu từ kinh doanh của cá nhân không cư trú</b>
      </td>
    </tr>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="1"/>
      <xsl:with-param name="ten" select="'Tổng số cá nhân có thu nhập'"/>
      <xsl:with-param name="ma" select="36"/>
      <xsl:with-param name="p" select="$ps/ct36"/>
      <xsl:with-param name="l" select="$lk/ct36"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="2"/>
      <xsl:with-param name="ten" select="'Tổng thu nhập tính thuế TNCN'"/>
      <xsl:with-param name="ma" select="37"/>
      <xsl:with-param name="p" select="$ps/ct37"/>
      <xsl:with-param name="l" select="$lk/ct37"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="3"/>
      <xsl:with-param name="ten" select="'Tổng doanh thu tính thuế GTGT'"/>
      <xsl:with-param name="ma" select="38"/>
      <xsl:with-param name="p" select="$ps/ct38"/>
      <xsl:with-param name="l" select="$lk/ct38"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="4"/>
      <xsl:with-param name="ten" select="'Tổng số thuế TNCN đã khấu trừ'"/>
      <xsl:with-param name="ma" select="39"/>
      <xsl:with-param name="p" select="$ps/ct39"/>
      <xsl:with-param name="l" select="$lk/ct39"/>
    </xsl:call-template>
    <xsl:call-template name="td">
      <xsl:with-param name="stt" select="5"/>
      <xsl:with-param name="ten" select="'Tổng số thuế GTGT'"/>
      <xsl:with-param name="ma" select="40"/>
      <xsl:with-param name="p" select="$ps/ct40"/>
      <xsl:with-param name="l" select="$lk/ct40"/>
    </xsl:call-template>
  </xsl:template>
</xsl:stylesheet>