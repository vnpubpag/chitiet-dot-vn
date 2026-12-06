<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" exclude-result-prefixes="xsl ihtkk xsi ixc exsl" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_PL_06TNCN_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="$kyKKhai"/>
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
				<tr>
					<td>
						<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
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
    <xsl:variable name="p" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_06_1_BK_TNCN"/>
    <xsl:variable name="m" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
    <xsl:if test="$p">
      <xsl:call-template name="tkhaiHeader_PL_06TNCN_TT89">
        <xsl:with-param name="mauTKhai" select="'06-1/BK-TNCN'"/>
        <xsl:with-param name="moTaBieuMau" select="$m"/>
        <xsl:with-param name="tenPL" select="'BẢNG KÊ CHI TIẾT CÁ NHÂN CÓ THU NHẬP TRONG NĂM TÍNH THUẾ'"/>
        <xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai mẫu số 06/TNCN kê khai vào hồ sơ khai thuế của tháng/quý cuối cùng trong năm tính thuế hoặc tháng/quý phát sinh việc chia, tách, hợp nhất, sáp nhập, giải thể, phá sản, chấm dứt hoạt động)'"/>
      </xsl:call-template>
      <div class="ndungtkhai_div">
        <div class="content">
          <xsl:call-template name="bangA">
            <xsl:with-param name="g" select="$p/TNTuChungKhoan"/>
          </xsl:call-template>
          <xsl:call-template name="bangB">
            <xsl:with-param name="g" select="$p/TNTuDauTuVon"/>
          </xsl:call-template>
          <xsl:call-template name="bangC">
            <xsl:with-param name="g" select="$p/CaNhanKhongCT"/>
          </xsl:call-template>
          <div>
            <b>D. CÁ NHÂN CÓ THU NHẬP TỪ CÁC KHOẢN THU KHÁC</b>
          </div>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'I'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ bản quyền, nhượng quyền thương mại'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNTuBanQuyen"/>
            <xsl:with-param name="a" select="61"/>
          </xsl:call-template>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'II'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ trúng thưởng'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNTuTrungThuong"/>
            <xsl:with-param name="a" select="65"/>
          </xsl:call-template>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'III'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng vốn của cá nhân không cư trú'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNCNVCaNhanKCT"/>
            <xsl:with-param name="a" select="69"/>
          </xsl:call-template>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'IV'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tên miền quốc gia Việt Nam “.vn”'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNCNTenMienVn"/>
            <xsl:with-param name="a" select="73"/>
          </xsl:call-template>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'V'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng kết quả giảm phát thải nhà kính, tín chỉ các bon'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNCNGiamPhatThai"/>
            <xsl:with-param name="a" select="77"/>
          </xsl:call-template>
          <xsl:call-template name="bangD">
            <xsl:with-param name="so" select="'VI'"/>
            <xsl:with-param name="ten" select="'Thu nhập từ chuyển nhượng tài sản số'"/>
            <xsl:with-param name="g" select="$p/TNTuKhoanThuKhac/TNCNTaiSanSo"/>
            <xsl:with-param name="a" select="81"/>
          </xsl:call-template>
        </div>
      </div>
      <xsl:call-template name="tkhaiFooter_06TNCN_TT89"/>
      <div>
        <b>
          <u>Ghi chú:</u>
        </b> Trường hợp chưa có mã chứng khoán thì khai thông tin mã số thuế của tổ chức phát hành chứng khoán tại chỉ tiêu [10].</div>
    </xsl:if>
    <table style="page-break-inside:avoid;width:100%">
      <tr>
        <td>
          <div id="sigDiv"/>
        </td>
      </tr>
    </table>
  </xsl:template>
  <xsl:template name="bangA">
    <xsl:param name="g"/>
    <div>
      <b>A. CÁ NHÂN CÓ THU NHẬP TỪ CHUYỂN NHƯỢNG CHỨNG KHOÁN</b>
    </div>
    <div class="align-r">
      <i>Đơn vị tiền: Đồng Việt Nam</i>
    </div>
    <table class="tkhai_table">
      <tr>
        <td>STT</td>
        <td>Họ và tên</td>
        <td>Mã số thuế</td>
        <td>Số định danh cá nhân/Hộ chiếu</td>
        <td>Mã chứng khoán</td>
        <td>Số lượng chứng khoán</td>
        <td>Tổng giá trị chuyển nhượng</td>
        <td>Số thuế TNCN phát sinh</td>
        <td>Số thuế được giảm theo hiệp định tránh đánh thuế hai lần</td>
        <td>Số thuế được miễn đối với chứng chỉ quỹ mở cá nhân nắm giữ từ 2 năm trở lên</td>
        <td>Số thuế TNCN đã khấu trừ</td>
      </tr>
      <tr>
        <td>[06]</td>
        <td>[07]</td>
        <td>[08]</td>
        <td>[09]</td>
        <td>[10]</td>
        <td>[11]</td>
        <td>[12]</td>
        <td>[13]</td>
        <td>[14]</td>
        <td>[15]</td>
        <td>[16]=[13]-[14]-[15]</td>
      </tr>
      <xsl:for-each select="$g/NDungTNTuChungKhoan">
        <tr>
          <td>
            <xsl:value-of select="position()"/>
          </td>
          <td>
            <xsl:value-of select="ct07_hoTen"/>
          </td>
          <td>
            <xsl:value-of select="ct08_mst"/>
          </td>
          <td>
            <xsl:value-of select="ct09_cmt"/>
          </td>
          <td>
            <xsl:value-of select="ct10"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct11)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct12)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct13)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct14)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct15)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct16)"/>
          </td>
        </tr>
      </xsl:for-each>
      <tr>
        <td colspan="5">
          <b>Tổng cộng</b>
        </td>
        <td>[17] <xsl:value-of select="ihtkk:formatNumber($g/ct17)"/></td>
        <td>[18] <xsl:value-of select="ihtkk:formatNumber($g/ct18)"/></td>
        <td>[19] <xsl:value-of select="ihtkk:formatNumber($g/ct19)"/></td>
        <td>[20] <xsl:value-of select="ihtkk:formatNumber($g/ct20)"/></td>
        <td>[21] <xsl:value-of select="ihtkk:formatNumber($g/ct21)"/></td>
        <td>[22] <xsl:value-of select="ihtkk:formatNumber($g/ct22)"/></td>
      </tr>
    </table>
  </xsl:template>
  <xsl:template name="bangB">
    <xsl:param name="g"/>
    <div>
      <b>B. CÁ NHÂN CÓ THU NHẬP TỪ ĐẦU TƯ VỐN</b>
    </div>
    <xsl:call-template name="bangChiTiet">
      <xsl:with-param name="ds" select="$g/NDungTNTuDauTuVon"/>
      <xsl:with-param name="g" select="$g"/>
      <xsl:with-param name="a" select="32"/>
      <xsl:with-param name="giam50" select="1"/>
    </xsl:call-template>
  </xsl:template>
  <xsl:template name="bangC">
    <xsl:param name="g"/>
    <div>
      <b>C. CÁ NHÂN KHÔNG CƯ TRÚ CÓ DOANH THU TỪ KINH DOANH</b>
    </div>
    <table class="tkhai_table">
      <tr>
        <td>STT</td>
        <td>Họ và tên</td>
        <td>Mã số thuế</td>
        <td>Số định danh cá nhân/Hộ chiếu</td>
        <td>Tổng thu nhập tính thuế TNCN</td>
        <td>Số thuế TNCN phát sinh</td>
        <td>Số thuế được giảm theo hiệp định</td>
        <td>Số thuế TNCN đã khấu trừ</td>
        <td>Tổng doanh thu tính thuế GTGT</td>
        <td>Số thuế GTGT</td>
      </tr>
      <xsl:for-each select="$g/NDungCaNhanKhongCT">
        <tr>
          <td>
            <xsl:value-of select="position()"/>
          </td>
          <td>
            <xsl:value-of select="ct38_hoTen"/>
          </td>
          <td>
            <xsl:value-of select="ct39_mst"/>
          </td>
          <td>
            <xsl:value-of select="ct40_cmt"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct41)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct42)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct43)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct44)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct45)"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(ct46)"/>
          </td>
        </tr>
      </xsl:for-each>
      <tr>
        <td colspan="4">
          <b>Tổng cộng</b>
        </td>
        <td>[47] <xsl:value-of select="ihtkk:formatNumber($g/ct47)"/></td>
        <td>[48] <xsl:value-of select="ihtkk:formatNumber($g/ct48)"/></td>
        <td>[49] <xsl:value-of select="ihtkk:formatNumber($g/ct49)"/></td>
        <td>[50] <xsl:value-of select="ihtkk:formatNumber($g/ct50)"/></td>
        <td>[51] <xsl:value-of select="ihtkk:formatNumber($g/ct51)"/></td>
        <td>[52] <xsl:value-of select="ihtkk:formatNumber($g/ct52)"/></td>
      </tr>
    </table>
  </xsl:template>
  <xsl:template name="bangD">
    <xsl:param name="so"/>
    <xsl:param name="ten"/>
    <xsl:param name="g"/>
    <xsl:param name="a"/>
    <div>
      <b>
        <xsl:value-of select="$so"/>. <xsl:value-of select="$ten"/></b>
    </div>
    <xsl:call-template name="bangChiTiet">
      <xsl:with-param name="ds" select="$g/*[starts-with(name(),'NDung')]"/>
      <xsl:with-param name="g" select="$g"/>
      <xsl:with-param name="a" select="$a"/>
      <xsl:with-param name="giam50" select="0"/>
    </xsl:call-template>
  </xsl:template>
  <xsl:template name="bangChiTiet">
    <xsl:param name="ds"/>
    <xsl:param name="g"/>
    <xsl:param name="a"/>
    <xsl:param name="giam50"/>
    <table class="tkhai_table">
      <tr>
        <td>STT</td>
        <td>Họ và tên</td>
        <td>Mã số thuế</td>
        <td>Số định danh cá nhân/Hộ chiếu</td>
        <td>Tổng thu nhập tính thuế TNCN</td>
        <td>Số thuế TNCN phát sinh</td>
        <td>Số thuế được giảm theo hiệp định</td>
        <xsl:if test="$giam50=1">
          <td>Số thuế được giảm 50%</td>
        </xsl:if>
        <td>Số thuế TNCN đã khấu trừ</td>
      </tr>
      <xsl:for-each select="$ds">
        <tr>
          <td>
            <xsl:value-of select="position()"/>
          </td>
          <td>
            <xsl:value-of select="*[contains(name(),'hoTen')]"/>
          </td>
          <td>
            <xsl:value-of select="*[contains(name(),'mst')]"/>
          </td>
          <td>
            <xsl:value-of select="*[contains(name(),'cmt')]"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(*[name()='ct27' or name()='ct57'])"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(*[name()='ct28' or name()='ct58'])"/>
          </td>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(*[name()='ct29' or name()='ct59'])"/>
          </td>
          <xsl:if test="$giam50=1">
            <td>
              <xsl:value-of select="ihtkk:formatNumber(ct30)"/>
            </td>
          </xsl:if>
          <td>
            <xsl:value-of select="ihtkk:formatNumber(*[name()='ct31' or name()='ct60'])"/>
          </td>
        </tr>
      </xsl:for-each>
      <tr>
        <td colspan="4">
          <b>Tổng cộng</b>
        </td>
        <td>
          <xsl:value-of select="ihtkk:formatNumber($g/*[name()=concat('ct',$a)])"/>
        </td>
        <td>
          <xsl:value-of select="ihtkk:formatNumber($g/*[name()=concat('ct',$a+1)])"/>
        </td>
        <td>
          <xsl:value-of select="ihtkk:formatNumber($g/*[name()=concat('ct',$a+2)])"/>
        </td>
        <xsl:if test="$giam50=1">
          <td>
            <xsl:value-of select="ihtkk:formatNumber($g/*[name()=concat('ct',$a+3)])"/>
          </td>
        </xsl:if>
        <td>
          <xsl:value-of select="ihtkk:formatNumber($g/*[name()=concat('ct',$a+3+$giam50)])"/>
        </td>
      </tr>
    </table>
  </xsl:template>
</xsl:stylesheet>