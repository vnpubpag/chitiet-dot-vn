<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[13] Mã số thuế: </b>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: 
                        </td>
						<td>
							<b>[18]</b> Fax: 
                        </td>
						<td>
							<b>[19]</b> E-mail: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td colspan="2"> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[13] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
     
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày 15/6/2015 của Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader">
		<xsl:with-param name="mauTKhai" select="'01/BC-SDHĐ-CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với cá nhân nộp thuế theo phương pháp khoán)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                      	<div> <b>A. TÌNH HÌNH SỬ DỤNG HOÁ ĐƠN BÁN HÀNG</b> </div>	<br/>
						 <table class="tkhai_table">
								<tr>
									<td class="align-c" rowspan="4"><b>STT</b></td>
									<td class="align-c" rowspan="4"><b>Ký hiệu mẫu hoá đơn</b></td>
									<td class="align-c" rowspan="4"><b>Ký hiệu hoá đơn</b></td>
									<td class="align-c" colspan="5"><b>Số tồn đầu kỳ, mua/phát hành trong kỳ</b></td>
									<td class="align-c" colspan="10"><b>Số sử dụng, xóa bỏ, mất, hủy trong kỳ</b></td>
									<td class="align-c" colspan="3" rowspan="3"><b>Tồn cuối kỳ</b></td>
								</tr>
								<tr>
									<td class="align-c" rowspan="3"><b>Tổng số</b></td>
									<td class="align-c" rowspan="2" colspan="2"><b>Số tồn đầu kỳ</b></td>
									<td class="align-c" colspan="2" rowspan="2"><b>Số mua/phát hành trong kỳ</b></td>
									<td class="align-c" colspan="3" rowspan="2"><b>Tổng số sử dụng, xóa bỏ, mất, hủy</b></td>
									<td class="align-c" colspan="7"><b>Trong đó</b></td>
								</tr>
								<tr>
									<td class="align-c" rowspan="2"><b>Số lượng đã sử dụng</b></td>
									<td class="align-c" colspan="2"><b>Xóa bỏ</b></td>
									<td class="align-c" colspan="2"><b>Mất</b></td>
									<td class="align-c" colspan="2"><b>Huỷ</b></td>

								</tr>
								<tr>
									<td class="align-c"><b>Từ số</b></td>
									<td class="align-c"><b>Đến số</b></td>
									<td class="align-c"><b>Từ số</b></td>
									<td class="align-c"><b>Đến số</b></td>
									<td class="align-c"><b>Từ số</b></td>
									<td class="align-c"><b>Đến số</b></td>
									<td class="align-c"><b>Cộng</b></td>
									<td class="align-c"><b>Số lượng</b></td>
                                    <td class="align-c"><b>Số</b></td>
									<td class="align-c"><b>Số lượng</b></td>
									<td class="align-c"><b>Số</b></td>
									<td class="align-c"><b>Số lượng</b></td>
									<td class="align-c"><b>Số</b></td>
									<td class="align-c"><b>Từ số</b></td>
									<td class="align-c"><b>Đến số</b></td>
									<td class="align-c"><b>Số lượng</b></td>
								</tr>
								<tr>
									<td class="align-c"><b>[05]</b></td>
									<td class="align-c"><b>[06]</b></td>
									<td class="align-c"><b>[07]</b></td>
									<td class="align-c"><b>[08]</b></td>
									<td class="align-c"><b>[09]</b></td>
									<td class="align-c"><b>[10]</b></td>
									<td class="align-c"><b>[11]</b></td>
									<td class="align-c"><b>[12]</b></td>
									<td class="align-c"><b>[13]</b></td>
									<td class="align-c"><b>[14]</b></td>
									<td class="align-c"><b>[15]</b></td>
									<td class="align-c"><b>[16]</b></td>
									<td class="align-c"><b>[17]</b></td>
									<td class="align-c"><b>[18]</b></td>
									<td class="align-c"><b>[19]</b></td>
									<td class="align-c"><b>[20]</b></td>
									<td class="align-c"><b>[21]</b></td>
									<td class="align-c"><b>[22]</b></td>
									<td class="align-c"><b>[23]</b></td>
									<td class="align-c"><b>[24]</b></td>
									<td class="align-c"><b>[25]</b></td>
								</tr>
								<xsl:for-each select="$tkchinh/THinhSDungHDonBH/CTietSDHDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct06"/></td>
								<td class="align-l"><xsl:value-of select="ct07"/></td>
								<td class="align-l"><xsl:value-of select="ct08"/></td>
								<td class="align-l"><xsl:value-of select="ct09"/></td>
								<td class="align-l"><xsl:value-of select="ct10"/></td>
								<td class="align-l"><xsl:value-of select="ct11"/></td>
								<td class="align-l"><xsl:value-of select="ct12"/></td>
								<td class="align-l"><xsl:value-of select="ct13"/></td>
								<td class="align-l"><xsl:value-of select="ct14"/></td>
								<td class="align-l"><xsl:value-of select="ct15"/></td>
								<td class="align-l"><xsl:value-of select="ct16"/></td>
								<td class="align-l"><xsl:value-of select="ct17"/></td>
								<td class="align-l"><xsl:value-of select="ct18"/></td>
								<td class="align-l"><xsl:value-of select="ct19"/></td>
								<td class="align-l"><xsl:value-of select="ct20"/></td>
								<td class="align-l"><xsl:value-of select="ct21"/></td>
								<td class="align-l"><xsl:value-of select="ct22"/></td>
								<td class="align-l"><xsl:value-of select="ct23"/></td>
								<td class="align-l"><xsl:value-of select="ct24"/></td>
								<td class="align-l"><xsl:value-of select="ct25"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							</table> <br/>
                     
					
				<div> <b>B. CHI TIẾT DOANH THU TÍNH THUẾ THEO HOÁ ĐƠN </b> </div>	<br/>
				<div><b>I. KHAI THUẾ GTGT, TNCN</b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"><b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Nội dung</b></td>
						<td class="align-c" rowspan="2"><b>Chỉ tiêu</b></td>
						<td class="align-c" rowspan="2"><b>Doanh thu theo hoá đơn  <br/> (a)</b></td>
						<td class="align-c" colspan="2"><b>Số thuế phải nộp</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Thuế GTGT <br/> (b)</b></td>
						<td class="align-c"><b>Thuế TNCN <br/> (c)</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Hoạt động phân phối, cung cấp hàng hoá</td>
						<td class="align-c"><b>[26]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/DThuTheoHDon/ct26)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueGTGT/ct26)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueTNCN/ct26)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Hoạt động dịch vụ, xây dựng không bao thầu nguyên vật liệu</td>
						<td class="align-c"><b>[27]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/DThuTheoHDon/ct27)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueGTGT/ct27)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueTNCN/ct27)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Hoạt động sản xuất, vận tải, dịch vụ có gắn với hàng hoá, xây dựng có bao thầu nguyên vật liệu</td>
						<td class="align-c"><b>[28]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/DThuTheoHDon/ct28)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueGTGT/ct28)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueTNCN/ct28)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Hoạt động kinh doanh khác</td>
						<td class="align-c"><b>[29]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/DThuTheoHDon/ct29)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueGTGT/ct29)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueTNCN/ct29)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tổng cộng</td>
						<td class="align-c"><b>[30]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/DThuTheoHDon/ct30)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueGTGT/ct30)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueGTGT_TNCN/ThueTNCN/ct30)"/></td>
					</tr>
				</table> <br/>
				<div><b>II. KHAI CÁC LOẠI THUẾ KHÁC</b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Nội dung</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Doanh thu, sản lượng, số lượng tính thuế <br/>(a)</b></td>
                        <td class="align-c"><b>Số thuế phải nộp <br/>(a)</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Khai thuế TTĐB</td>
						<td class="align-c"><b>[31]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT31/doanhThu)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT31/soThuePNop)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Khai thuế tài nguyên</td>
						<td class="align-c"><b>[32]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT32/doanhThu)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT32/soThuePNop)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Khai thuế bảo vệ môi trường</td>
						<td class="align-c"><b>[33]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT33/doanhThu)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT33/soThuePNop)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Khai phí bảo vệ môi trường</td>
						<td class="align-c"><b>[34]</b></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT34/doanhThu)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CTietDThuTThue/KThueKhac/CT34/soThuePNop)"/></td>
					</tr>
				</table>
				<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>