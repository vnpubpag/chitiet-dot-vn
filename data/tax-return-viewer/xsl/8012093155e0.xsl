<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_TB_DVHT">
		<xsl:param name="mauTKhai"/>
		<div class="header_div">
			
			<div style="text-align:right"><b>Mẫu số: <xsl:value-of select="$mauTKhai"/></b></div><br/>
			
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$tkchinh/TT_DonViThongBao/ten_DonViThongBao"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/so_ThongBao">									
                            Số: <xsl:value-of select="$tkchinh/so_ThongBao"/>
						</xsl:if>
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TB_DVHT">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:50% "/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:50%;text-align:center">
						<b>ĐƠN VỊ THỰC HIỆN THÔNG BÁO hoặc ĐẠI DIỆN<br/>HỢP PHÁP CỦA ĐƠN VỊ THỰC HIỆN THÔNG BÁO</b>
						<br/>
						<i>(Ký, ghi rõ họ tên và đóng dấu (nếu có))</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:50%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:50%"/>
					<td style="width:50%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:call-template name="tkhaiHeader_01_TB_DVHT">
				<xsl:with-param name="mauTKhai" select="'01/TB-ĐVHT'"/>
			</xsl:call-template>
	    
		<div style="width:90%;padding-top: 6pt;text-align:center"><b>THÔNG BÁO<br/> 
		Đơn vị hợp thành chịu trách nhiệm kê khai và danh sách các đơn vị hợp thành<br/>
		thuộc đối tượng áp dụng Nghị quyết số 107/2023/QH15</b>
		</div><br/>
		
		<div>
			<div style="padding-top: 6pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/LoaiThongBao/nnt_ThongBaoLanDau= 'true'">
					          ☒ Thông báo lần đầu</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/nnt_ThongBaoLanDau= 'false'">
					          ☐ Thông báo lần đầu</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/cqt_ThongBaoLanDau= 'true'">
					          ☒ Thông báo lần đầu sau khi cơ quan thuế chỉ định</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/cqt_ThongBaoLanDau= 'false'">
					          ☐ Thông báo lần đầu sau khi cơ quan thuế chỉ định</xsl:if>
					
					<xsl:if test="$tkchinh/LoaiThongBao/nnt_ThongBaoLanDau= '1'">
					          ☒ Thông báo lần đầu</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/nnt_ThongBaoLanDau= '0'">
					          ☐ Thông báo lần đầu</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/cqt_ThongBaoLanDau= '1'">
					          ☒ Thông báo lần đầu sau khi cơ quan thuế chỉ định</xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/cqt_ThongBaoLanDau= '0'">
					          ☐ Thông báo lần đầu sau khi cơ quan thuế chỉ định</xsl:if>
				</label>
			</div>
			<div style="padding-top: 6pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/LoaiThongBao/thong_BaoThayDoi= 'true'">
					          ☒ Thông báo thay đổi
					          Thay đổi lần thứ: <xsl:value-of select="$tkchinh/LoaiThongBao/thay_DoiLanThu"/></xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/thong_BaoThayDoi= 'false'">
					          ☐ Thông báo thay đổi
					          Thay đổi lần thứ: <xsl:value-of select="$tkchinh/LoaiThongBao/thay_DoiLanThu"/></xsl:if>
					
					<xsl:if test="$tkchinh/LoaiThongBao/thong_BaoThayDoi= '1'">
					          ☒ Thông báo thay đổi
					          Thay đổi lần thứ: <xsl:value-of select="$tkchinh/LoaiThongBao/thay_DoiLanThu"/></xsl:if>
					<xsl:if test="$tkchinh/LoaiThongBao/thong_BaoThayDoi= '0'">
					          ☐ Thông báo thay đổi
					          Thay đổi lần thứ: <xsl:value-of select="$tkchinh/LoaiThongBao/thay_DoiLanThu"/></xsl:if>
				</label>
			</div>
			<div style="padding-top: 15pt;text-align:justify">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungQDMTT= 'true'">
					          ☒ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về thuế thu nhập doanh nghiệp bổ sung tối thiểu nội địa đạt chuẩn (QDMTT)
					</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungQDMTT= 'false'">
					          ☐ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về thuế thu nhập doanh nghiệp bổ sung tối thiểu nội địa đạt chuẩn (QDMTT)
					</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungQDMTT= '1'">
					          ☒ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về thuế thu nhập doanh nghiệp bổ sung tối thiểu nội địa đạt chuẩn (QDMTT)
					</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungQDMTT= '0'">
					          ☐ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về thuế thu nhập doanh nghiệp bổ sung tối thiểu nội địa đạt chuẩn (QDMTT)
					</xsl:if>
				</label>
			</div>
			<div style="padding-top: 6pt">          
			     Thông tin về loại đối tượng áp dụng quy định QDMTT:</div>	
			<div style="padding-top: 4pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanDaQuocGia= 'true'">
					          
					     ☒ Đơn vị hợp thành của Tập đoàn đa quốc gia</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanDaQuocGia= 'false'">
					          
					     ☐ Đơn vị hợp thành của Tập đoàn đa quốc gia</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanDaQuocGia= '1'">
					          
					     ☒ Đơn vị hợp thành của Tập đoàn đa quốc gia</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanDaQuocGia= '0'">
					          
					     ☐ Đơn vị hợp thành của Tập đoàn đa quốc gia</xsl:if>
				</label>
			</div>	
			<div style="padding-top: 4pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/lien_DoanhKhongThanhVien= 'true'">
					          
					     ☒ Liên doanh không phải thành viên của Tập đoàn liên doanh</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/lien_DoanhKhongThanhVien= 'false'">
					          
					     ☐ Liên doanh không phải thành viên của Tập đoàn liên doanh</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/lien_DoanhKhongThanhVien= '1'">
					          
					     ☒ Liên doanh không phải thành viên của Tập đoàn liên doanh</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/lien_DoanhKhongThanhVien= '0'">
					          
					     ☐ Liên doanh không phải thành viên của Tập đoàn liên doanh</xsl:if>
				</label>
			</div>	
			<div style="padding-top: 4pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/cong_TyThanhVienLienDoanh= 'true'">
					          
					     ☒ Công ty thành viên thuộc Tập đoàn liên doanh</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/cong_TyThanhVienLienDoanh= 'false'">
					          
					     ☐ Công ty thành viên thuộc Tập đoàn liên doanh</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/cong_TyThanhVienLienDoanh= '1'">
					          
					     ☒ Công ty thành viên thuộc Tập đoàn liên doanh</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/cong_TyThanhVienLienDoanh= '0'">
					          
					     ☐ Công ty thành viên thuộc Tập đoàn liên doanh</xsl:if>
				</label>
			</div>	
			<div style="padding-top: 4pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanCon= 'true'">
					          
					     ☒ Đơn vị hợp thành của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanCon= 'false'">
					          
					     ☐ Đơn vị hợp thành của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanCon= '1'">
					          
					     ☒ Đơn vị hợp thành của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanCon= '0'">
					          
					     ☐ Đơn vị hợp thành của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
				</label>
			</div>	
			<div style="padding-top: 4pt">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_KhongThanhVienTapDoanCon= 'true'">
					          
					     ☒ Đơn vị hợp thành có công ty mẹ tối cao là chủ sở hữu thiểu số không phải là thành viên của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_KhongThanhVienTapDoanCon= 'false'">
					          
					     ☐ Đơn vị hợp thành có công ty mẹ tối cao là chủ sở hữu thiểu số không phải là thành viên của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_KhongThanhVienTapDoanCon= '1'">
					          
					     ☒ Đơn vị hợp thành có công ty mẹ tối cao là chủ sở hữu thiểu số không phải là thành viên của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_KhongThanhVienTapDoanCon= '0'">
					          
					     ☐ Đơn vị hợp thành có công ty mẹ tối cao là chủ sở hữu thiểu số không phải là thành viên của Tập đoàn con có công ty mẹ tối cao là chủ sở hữu thiểu số</xsl:if>
				</label>
			</div>
			<div style="padding-top: 6pt;text-align:justify">
				<label class="align-l">
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungIIR= 'true'">
					          ☒ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về tổng hợp thu nhập chịu thuế tối thiểu (IIR)
					</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungIIR= 'false'">
					          ☐ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về tổng hợp thu nhập chịu thuế tối thiểu (IIR)
					</xsl:if>
					
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungIIR= '1'">
					          ☒ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về tổng hợp thu nhập chịu thuế tối thiểu (IIR)
					</xsl:if>
					<xsl:if test="$tkchinh/DoiTuongApDung/doi_TuongApDungIIR= '0'">
					          ☐ Tập đoàn đa quốc gia thuộc đối tượng áp dụng quy định về tổng hợp thu nhập chịu thuế tối thiểu (IIR)
					</xsl:if>
				</label>
			</div>
			<div style="padding-top: 15pt">          Nội dung thông báo thay đổi:</div>	
			<div style="padding-top: 6pt;text-align:justify">
				<label class="align-l">
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiDVHTKeKhai= 'true'">
					          ☒ Thay đổi đơn vị hợp thành chịu trách nhiệm kê khai
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiDVHTKeKhai= 'false'">
					          ☐ Thay đổi đơn vị hợp thành chịu trách nhiệm kê khai
					</xsl:if>
					
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiDVHTKeKhai= '1'">
					          ☒ Thay đổi đơn vị hợp thành chịu trách nhiệm kê khai
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiDVHTKeKhai= '0'">
					          ☐ Thay đổi đơn vị hợp thành chịu trách nhiệm kê khai
					</xsl:if>
				</label>
			</div>
			<div style="padding-top: 6pt;text-align:justify">
				<label class="align-l">
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinQDMTT= 'true'">
					          ☒ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định QDMTT
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinQDMTT= 'false'">
					          ☐ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định QDMTT
					</xsl:if>
					
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinQDMTT= '1'">
					          ☒ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định QDMTT
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinQDMTT= '0'">
					          ☐ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định QDMTT
					</xsl:if>
				</label>
			</div>
			<div style="padding-top: 6pt;text-align:justify">
				<label class="align-l">
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinIIR= 'true'">
					          ☒ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinIIR= 'false'">
					          ☐ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR
					</xsl:if>
					
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinIIR= '1'">
					          ☒ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR
					</xsl:if>
					<xsl:if test="$tkchinh/NoiDungThayDoi/thay_DoiThongTinIIR= '0'">
					          ☐ Thay đổi thông tin đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR
					</xsl:if>
				</label>
			</div>	
		</div><br/>

		
		<div style="width:90%;padding-top: 6pt;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		
		<div>          <b>I. Thông tin chung</b></div>
		
		<div style="padding-top: 6pt">          1. Tên đơn vị thông báo: <xsl:value-of select="$tkchinh/TT_DonViThongBao/ten_DonViThongBao"/></div>
		
		<div style="padding-top: 6pt;text-align:justify">          2. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) 
		tại quốc gia nơi thành lập của đơn vị thông báo: <xsl:value-of select="$tkchinh/TT_DonViThongBao/mst_DonViThongBao"/></div>
		
		<div style="padding-top: 6pt">          3. Địa chỉ trụ sở chính của đơn vị thông báo: <xsl:value-of select="$tkchinh/TT_DonViThongBao/diaChi_DonViThongBao"/></div>
		
		<div style="padding-top: 6pt">          4. Số điện thoại của đơn vị thông báo: <xsl:value-of select="$tkchinh/TT_DonViThongBao/sdt_DonViThongBao"/></div>
		
		<div style="padding-top: 6pt">              Email của đơn vị thông báo: <xsl:value-of select="$tkchinh/TT_DonViThongBao/email_DonViThongBao"/></div>
		
		<table class="tkhai_table">
					<tr>
						<td rowspan="2" class="align-c"><b>TT</b></td>
						<td rowspan="2" class="align-c"><b>5. Tên Công ty mẹ tối cao</b></td>
						<td rowspan="2" class="align-c"><b>6. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) tại quốc gia nơi thành lập của Công ty mẹ tối cao</b></td>
						<td rowspan="2" class="align-c"><b>7. Địa chỉ trụ sở chính của Công ty mẹ tối cao</b></td>
						<td colspan="2" class="align-c"><b>8. Năm tài chính của Công ty mẹ tối cao</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Từ</b></td>
						<td class="align-c"><b>Đến</b></td>
					</tr>						
					<xsl:for-each select="$tkchinh/DS_CongTyMeToiCao/ChiTietDanhSach">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-j"><xsl:value-of select="ten_CongTyMeToiCao"/></td>
							<td class="align-c"><xsl:value-of select="mst_CongTyMeToiCao"/></td>
							<td class="align-j"><xsl:value-of select="diaChi_CongTyMeToiCao"/></td>
							<td class="align-c"><xsl:value-of select="nam_TCCongTyMeToiCaoTu"/></td>
							<td class="align-c"><xsl:value-of select="nam_TCCongTyMeToiCaoDen"/></td>
						</tr>														 
					</xsl:for-each>
		</table>
		
		<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/lien_DoanhKhongThanhVien= 'true'">
		
			<div style="padding-top: 6pt">          9. Tên Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/ten_LienDoanh"/></div>
			
			<div style="padding-top: 6pt;text-align:justify">          10. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) 
			tại quốc gia nơi thành lập của của Liên doanh, Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/mst_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          11. Địa chỉ trụ sở chính của Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/diaChi_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          12. Năm tài chính của Liên doanh, Công ty mẹ có sở hữu thiểu số: 
			Từ <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhTu"/> 
			đến <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhDen"/></div>
		</xsl:if>
		
		<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/cong_TyThanhVienLienDoanh= 'true'">
		
			<div style="padding-top: 6pt">          9. Tên Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/ten_LienDoanh"/></div>
			
			<div style="padding-top: 6pt;text-align:justify">          10. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) 
			tại quốc gia nơi thành lập của của Liên doanh, Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/mst_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          11. Địa chỉ trụ sở chính của Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/diaChi_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          12. Năm tài chính của Liên doanh, Công ty mẹ có sở hữu thiểu số: 
			Từ <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhTu"/> 
			đến <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhDen"/></div>
		</xsl:if>
		
		<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_TapDoanCon= 'true'">
		
			<div style="padding-top: 6pt">          9. Tên Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/ten_LienDoanh"/></div>
			
			<div style="padding-top: 6pt;text-align:justify">          10. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) 
			tại quốc gia nơi thành lập của của Liên doanh, Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/mst_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          11. Địa chỉ trụ sở chính của Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/diaChi_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          12. Năm tài chính của Liên doanh, Công ty mẹ có sở hữu thiểu số: 
			Từ <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhTu"/> 
			đến <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhDen"/></div>
		</xsl:if>
		
		<xsl:if test="$tkchinh/DoiTuongApDung/loai_ApDungQDMTT/dvht_KhongThanhVienTapDoanCon= 'true'">
		
			<div style="padding-top: 6pt">          9. Tên Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/ten_LienDoanh"/></div>
			
			<div style="padding-top: 6pt;text-align:justify">          10. Mã số thuế/Mã số doanh nghiệp (hoặc tương tự) 
			tại quốc gia nơi thành lập của của Liên doanh, Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/mst_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          11. Địa chỉ trụ sở chính của Liên doanh, 
			Công ty mẹ có sở hữu thiểu số: <xsl:value-of select="$tkchinh/TT_LienDoanh/diaChi_LienDoanh"/></div>
			
			<div style="padding-top: 6pt">          12. Năm tài chính của Liên doanh, Công ty mẹ có sở hữu thiểu số: 
			Từ <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhTu"/> 
			đến <xsl:value-of select="$tkchinh/TT_LienDoanh/nam_TCLienDoanhDen"/></div>
		</xsl:if>
		
		<div style="padding-top: 6pt">          <b>II. Thông tin về đơn vị hợp thành 
		chịu trách nhiệm kê khai</b></div>
		
		<div style="padding-top: 6pt">          1. Tên đơn vị hợp thành 
		chịu trách nhiệm kê khai: <xsl:value-of select="$tkchinh/TT_DVHTKeKhai/ten_DVHTKeKhai"/></div>
		
		<div style="padding-top: 6pt">          2. Mã số thuế đã được cấp tại 
		Việt Nam: <xsl:value-of select="$tkchinh/TT_DVHTKeKhai/mst_DVHTKeKhai"/></div>
		
		<div style="padding-top: 6pt">          3. Địa chỉ 
		trụ sở chính: <xsl:value-of select="$tkchinh/TT_DVHTKeKhai/diaChi_DVHTKeKhai"/>
		          Xã/Phường/Đặc khu: <xsl:value-of select="$tkchinh/TT_DVHTKeKhai/ten_XaDVHTKeKhai"/>
		          Tỉnh: <xsl:value-of select="$tkchinh/TT_DVHTKeKhai/ten_TinhDVHTKeKhai"/></div>
		
		<div style="padding-top: 6pt">          <b>III. Danh sách các đơn vị hợp thành thuộc đối tượng áp dụng Nghị quyết số 107/2023/QH15</b></div>
		
		<div class="ndungtkhai_div">
            <div class="content">
               <div style="padding-top: 6pt;padding-bottom: 6pt">          <b>1. Danh sách đơn vị hợp thành thuộc đối tượng áp dụng quy định QDMTT</b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>TT</b></td>
						<td class="align-c"><b>Mã số thuế đã được cấp tại Việt Nam</b></td>
						<td class="align-c"><b>Tên đơn vị hợp thành</b></td>
						<td class="align-c"><b>Địa chỉ trụ sở chính</b></td>
					</tr>				
					<xsl:for-each select="$tkchinh/DS_DVHT_QDMTT/ChiTietDanhSach">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-c"><xsl:value-of select="maSoThue"/></td>
							<td class="align-j"><xsl:value-of select="ten_DVHT"/></td>
							<td class="align-j"><xsl:value-of select="dia_Chi"/></td>
						</tr>														 
					</xsl:for-each>
				</table>
				
				<div style="padding-top: 6pt">          <b>2. Danh sách đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR</b></div>
				<div style="padding-top: 6pt;padding-bottom: 6pt">          <b>2.1. Thông tin về các công ty mẹ thuộc đối tượng áp dụng quy định IIR</b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>TT</b></td>
						<td class="align-c"><b>Loại hình công ty mẹ</b></td>
						<td class="align-c"><b>Mã số thuế đã được cấp tại Việt Nam</b></td>
						<td class="align-c"><b>Tên Công ty mẹ</b></td>
						<td class="align-c"><b>Địa chỉ trụ sở chính</b></td>
					</tr>				
					<xsl:for-each select="$tkchinh/DS_CongTyMe_IIR/ChiTietDanhSach">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-j"><xsl:value-of select="ten_LoaiHinhCongTyMe"/></td>
							<td class="align-c"><xsl:value-of select="maSoThue"/></td>
							<td class="align-j"><xsl:value-of select="ten_CongTyMe"/></td>
							<td class="align-j"><xsl:value-of select="dia_Chi"/></td>
						</tr>														 
					</xsl:for-each>
				</table>
			
				<div style="padding-top: 6pt;padding-bottom: 6pt">          <b>2.2. Thông tin về các đơn vị hợp thành thuộc đối tượng áp dụng quy định IIR </b></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>TT</b></td>
						<td class="align-c"><b>Mã số thuế/Mã số doanh nghiệp (hoặc tương tự)</b></td>
						<td class="align-c"><b>Tên đơn vị hợp thành</b></td>
						<td class="align-c"><b>Quốc gia cư trú</b></td>
						<td class="align-c"><b>Địa chỉ trụ sở chính</b></td>
					</tr>				
					<xsl:for-each select="$tkchinh/DS_DVHT_IIR/ChiTietDanhSach">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-c"><xsl:value-of select="maSoThue"/></td>
							<td class="align-j"><xsl:value-of select="ten_DVHT"/></td>
							<td class="align-j"><xsl:value-of select="ten_QuocGiaCuTru"/></td>
							<td class="align-j"><xsl:value-of select="dia_Chi"/></td>
						</tr>														 
					</xsl:for-each>
				</table>
			
			</div>
		</div><br/>			
		
		<div>          <xsl:value-of select="$tkchinh/TT_DonViThongBao/ten_DonViThongBao"/> cam kết về tính chính xác, 
			trung thực và hoàn toàn chịu trách nhiệm trước pháp luật về nội dung của văn bản này.</div>
		
		<xsl:call-template name="tkhaiFooter_01_TB_DVHT"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
	
</xsl:stylesheet>